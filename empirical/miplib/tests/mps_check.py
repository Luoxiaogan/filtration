"""Exact feasibility/objective checker for a MIPLIB .sol against a .mps file.

Mirrors the three columns MIPLIB publishes per submitted solution
(Int. Viol / Cons. Viol / Obj. Viol). Pure stdlib, exact rational arithmetic.
"""
import gzip, re
from decimal import Decimal, InvalidOperation
from fractions import Fraction as F


class SolutionFormatError(ValueError):
    pass


def _num(tok):
    """Exact Fraction from an MPS/sol numeric token, including E-notation."""
    try:
        return F(Decimal(tok))
    except (InvalidOperation, ValueError, ArithmeticError):
        raise SolutionFormatError(f"not a number: {tok!r}")

INF = None  # represents +/- infinity as None with a sign flag


def _open(p):
    return gzip.open(p, "rt", errors="replace") if p.endswith(".gz") else open(p, errors="replace")


def read_mps(path):
    obj_name = None
    rows = {}           # name -> sense
    order = []
    cols = {}           # var -> {row: coef}
    obj = {}            # var -> coef
    is_int = set()
    lo, up = {}, {}
    explicit_lo = set()
    rhs = {}
    rng = {}
    maximize = False
    sec = None
    int_mode = False
    with _open(path) as fh:
        for raw in fh:
            if not raw.strip() or raw.startswith("*"):
                continue
            if raw[0] not in " \t":
                sec = raw.split()[0]
                if sec == "OBJSENSE":
                    pending_sense = True
                continue
            p = raw.split()
            if sec == "OBJSENSE":
                if p[0].upper().startswith("MAX"):
                    maximize = True
            elif sec == "ROWS":
                sense, name = p[0], p[1]
                rows[name] = sense
                if sense == "N" and obj_name is None:
                    obj_name = name
                elif sense != "N":
                    order.append(name)
            elif sec == "COLUMNS":
                if len(p) > 2 and p[1] == "'MARKER'":
                    int_mode = "INTORG" in raw
                    continue
                var = p[0]
                if var not in cols:
                    cols[var] = {}
                    lo[var], up[var] = F(0), None
                    if int_mode:
                        is_int.add(var)
                for i in range(1, len(p) - 1, 2):
                    r, v = p[i], _num(p[i + 1])
                    if r == obj_name:
                        obj[var] = obj.get(var, F(0)) + v
                    else:
                        cols[var][r] = cols[var].get(r, F(0)) + v
            elif sec == "RHS":
                for i in range(1, len(p) - 1, 2):
                    if p[i] == obj_name:
                        continue
                    rhs[p[i]] = _num(p[i + 1])
            elif sec == "RANGES":
                for i in range(1, len(p) - 1, 2):
                    rng[p[i]] = _num(p[i + 1])
            elif sec == "BOUNDS":
                btype, var = p[0].upper(), p[2]
                val = _num(p[3]) if len(p) > 3 else None
                if btype == "UP":
                    up[var] = val
                    if val < 0 and var not in explicit_lo:
                        lo[var] = None            # MPS quirk: negative UP frees the lower bound
                elif btype == "LO":
                    lo[var] = val; explicit_lo.add(var)
                elif btype == "FX":
                    lo[var] = up[var] = val; explicit_lo.add(var)
                elif btype == "FR":
                    lo[var] = None; up[var] = None; explicit_lo.add(var)
                elif btype == "MI":
                    lo[var] = None; explicit_lo.add(var)
                elif btype == "PL":
                    up[var] = None
                elif btype == "BV":
                    lo[var], up[var] = F(0), F(1); is_int.add(var); explicit_lo.add(var)
                elif btype == "LI":
                    lo[var] = val; is_int.add(var); explicit_lo.add(var)
                elif btype == "UI":
                    up[var] = val; is_int.add(var)
                else:
                    raise ValueError(f"unsupported bound type {btype}")
    return dict(obj_name=obj_name, rows=rows, order=order, cols=cols, obj=obj,
                is_int=is_int, lo=lo, up=up, rhs=rhs, rng=rng, maximize=maximize)


_HEADER_RE = re.compile(
    r"^(objective value|solution status|primal solution values|"
    r"all other variables are zero|objective)\s*[:=]", re.I)


def read_sol(path):
    """Read a solution file.

    Accepts every format MIPLIB itself hosts for this instance plus what the installed
    solvers emit:

    - an optional ``=obj= <value>`` line, and other ``=tag=`` lines, which are ignored;
    - ``#`` or ``*`` comment lines (CPLEX writes these) and blank lines;
    - SCIP-style headers such as ``objective value:  499110528`` and ``solution status: ...``;
    - ``<variable> <value>`` lines, with any further tokens on the line ignored
      (SCIP appends ``(obj:...)``). Values may use E-notation.

    Variables that do not appear are taken as 0. A repeated variable is an error.
    """
    x, stated = {}, None
    with _open(path) as fh:
        for lineno, raw in enumerate(fh, 1):
            line = raw.strip()
            if not line or line[0] in "#*":
                continue
            p = line.split()
            if p[0] == "=obj=":
                if len(p) < 2:
                    raise SolutionFormatError(f"line {lineno}: =obj= with no value")
                if stated is None:
                    stated = _num(p[1])
                continue
            if p[0].startswith("="):          # =best=, =opt=, =unkn=, ...
                continue
            m = _HEADER_RE.match(line)
            if m:
                if m.group(1).lower() == "objective value" and stated is None:
                    tail = line[m.end():].split()
                    if tail:
                        try:
                            stated = _num(tail[0])
                        except SolutionFormatError:
                            pass
                continue
            if len(p) < 2:
                raise SolutionFormatError(
                    f"line {lineno}: expected '<variable> <value>', got {line!r}")
            if p[0].endswith(":"):
                raise SolutionFormatError(f"line {lineno}: unrecognised header {line!r}")
            if p[0] in x:
                raise SolutionFormatError(f"line {lineno}: variable {p[0]!r} appears twice")
            try:
                x[p[0]] = _num(p[1])
            except SolutionFormatError as exc:
                raise SolutionFormatError(f"line {lineno}: {exc}") from None
    return x, stated


def check(mps, sol, int_tol=F(1, 10**6), rel_tol=F(1, 10**6)):
    m = read_mps(mps)
    x, stated = read_sol(sol)
    unknown = sorted(set(x) - set(m["cols"]))
    report = {"unknown_vars": unknown, "n_unknown": len(unknown)}

    def val(v):
        return x.get(v, F(0))

    report["violations"] = issues = []
    # integrality
    iv = F(0)
    for v in m["is_int"]:
        d = abs(val(v) - round(val(v)))
        if d > int_tol:
            issues.append(dict(kind="integrality", variable=v, value=str(val(v)), violation=str(d)))
        iv = max(iv, d)
    # bounds
    bv = F(0)
    for v in m["cols"]:
        t = val(v)
        l, u = m["lo"][v], m["up"][v]
        if (l is not None and t < l - int_tol) or (u is not None and t > u + int_tol):
            issues.append(dict(kind="bound", variable=v, value=str(t),
                               lower=str(l) if l is not None else None,
                               upper=str(u) if u is not None else None))
        if l is not None and t < l:
            bv = max(bv, l - t)
        if u is not None and t > u:
            bv = max(bv, t - u)
    # rows
    acts = {r: F(0) for r in m["order"]}
    for v, row in m["cols"].items():
        t = val(v)
        if t:
            for r, c in row.items():
                acts[r] += c * t
    cv = F(0); worst = None
    for r in m["order"]:
        sense, a = m["rows"][r], acts[r]
        b = m["rhs"].get(r, F(0))
        if r in m["rng"]:
            g = abs(m["rng"][r])
            loside, hiside = (b, b + g) if sense in ("G", "E") else (b - g, b)
            if sense == "E" and m["rng"][r] < 0:
                loside, hiside = b - g, b
            d = max(loside - a, a - hiside, F(0))
        elif sense == "E":
            d = abs(a - b)
        elif sense == "L":
            d = max(a - b, F(0))
        else:
            d = max(b - a, F(0))
        scale = max(F(1), abs(b))
        if d / scale > rel_tol:
            limits = ([str(loside), str(hiside)] if r in m["rng"] else
                      [None if sense == "L" else str(b), None if sense == "G" else str(b)])
            issues.append(dict(kind="constraint", row=r, activity=str(a),
                               interval=limits, violation=str(d), relative=float(d / scale)))
        if d / scale > cv:
            cv, worst = d / scale, r
    objective = sum(c * val(v) for v, c in m["obj"].items())
    report.update(
        n_vars=len(m["cols"]), n_rows=len(m["order"]), n_int=len(m["is_int"]),
        integrality_violation=float(iv), bound_violation=float(bv),
        relative_constraint_violation=float(cv), worst_row=worst,
        objective_exact=str(objective), objective=float(objective),
        stated_objective=str(stated) if stated is not None else None,
        stated_objective_error=str(abs(objective - stated)) if stated is not None else None,
        feasible=not issues and not unknown,
        strictly_feasible=not (iv or bv or cv or unknown),
    )
    return report
