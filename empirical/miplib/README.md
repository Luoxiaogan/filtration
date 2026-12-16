# MIPLIB 2017 · open problems

The 164 instances below were listed as open by both [MIPLIB v38](https://miplib.zib.de/downloads/miplib2017-v38.solu) and [LLM4MIP](https://llm4mip.github.io/instances/) in our 16 December 2026 snapshot. Research notes are AI-assisted drafts and published results have not been independently checked here.

MIPLIB listed 210 open instances. We have set aside the [46 instances with an optimality claim in LLM4MIP](../../candidates/empirical/), including two claims under tolerances. Four of the remaining cases have no published feasible vector.

## Explore

From this directory, choose either command, replacing `liu` with a case-sensitive ID from the table.

```sh
./run.sh --local problems/liu
./run.sh --modal problems/liu --cpu 4 --memory 16GiB --timeout 2h
```

See [setup and costs](../../). Save work under `/work`, mapped locally to `work/<id>/` and on Modal to a separate volume. The launcher requests a CPU sandbox. Large models can require more RAM than the default.

Each build downloads the original compressed instance to `/app/model.mps.gz` and a historical vector to `/app/reference.sol` when available. The vector is identified by submission ID. A rounded headline and a particular file can differ. Models with pinned SHA-256 values in `problem.toml` are checked at download time. Other downloads use the current upstream files and record the model hash in the image. The MIT license covers Filtration code. Data remain subject to [MIPLIB's terms](https://miplib.zib.de/).

## Read the numbers

The table uses the published minimization objective. An em dash means no known feasible point in this snapshot. **Review numbers** flags a difference between sources or a precision concern. A solver log or a study's reported bound alone cannot establish optimality.

The experimental primal checker supports plain MPS models and sparse solution files. Put one variable name and value on each line. Omitted variables are zero. From the shell, use `verify /work/answer.sol` for diagnostics. For a local file, run `./run.sh --local problems/liu --check work/liu/answer.sol` from this directory. The latter runs in a separate offline container after building the image. Model formats and resource requirements vary. This checker has not been qualified on the full collection and does not verify optimality certificates.

The checker uses rational arithmetic and tolerances of 10⁻⁶ for bounds and integrality, and 10⁻⁶ × max(1, |RHS|) for rows. Positive improvement means a lower cost than the stated v38 reference. Comparisons are omitted for missing or flagged references. A tolerance-only gain needs review.

We thank the MIPLIB contributors and [LLM4MIP](https://llm4mip.github.io/) authors Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye for publishing instances, research notes and results.

## Instances

| Instance | MIPLIB v38 | Research task |
| --- | ---: | --- |
| [bab3](problems/bab3/) | -656214.9542 | Improve or prove |
| [bharat](problems/bharat/) | 3922741.676168655 | Improve or prove |
| [bley_xs1](problems/bley_xs1/) | 3855895.859999982 | Improve or prove |
| [bley_xs1noM](problems/bley_xs1noM/) | 3855895.859999944 | Improve or prove |
| [bmocbd3](problems/bmocbd3/) | -373596215.4434082 | Improve or prove |
| [cdc7-4-3-2](problems/cdc7-4-3-2/) | -333.0 | Improve or prove |
| [cdma](problems/cdma/) | -2.48e+16 | Review numbers |
| [cmflsp40-36-2-10](problems/cmflsp40-36-2-10/) | 66452234.49456009 | Improve or prove |
| [cmflsp60-36-2-6](problems/cmflsp60-36-2-6/) | 73891245.38458699 | Review numbers |
| [comp12-2idx](problems/comp12-2idx/) | 274.0 | Improve or prove |
| [core2586-950](problems/core2586-950/) | 944.0 | Improve or prove |
| [core4284-1064](problems/core4284-1064/) | 1061.0 | Improve or prove |
| [core4872-1529](problems/core4872-1529/) | 1526.0 | Improve or prove |
| [d20200](problems/d20200/) | 12236.0 | Improve or prove |
| [dano3mip](problems/dano3mip/) | 655.0326086956521 | Improve or prove |
| [datt256](problems/datt256/) | — | First feasible |
| [dc1l](problems/dc1l/) | 1757816.6901 | Improve or prove |
| [dlr1](problems/dlr1/) | 2708064.1369803 | Review numbers |
| [dlr2](problems/dlr2/) | 11879820.72148148 | Improve or prove |
| [ds-big](problems/ds-big/) | 187.3335805 | Improve or prove |
| [dws012-01](problems/dws012-01/) | 82030.53014261134 | Improve or prove |
| [dws012-02](problems/dws012-02/) | 119443.3107243443 | Improve or prove |
| [dws012-03](problems/dws012-03/) | 139953.3961534441 | Improve or prove |
| [eva1aprime5x5opt](problems/eva1aprime5x5opt/) | -17.94807560443689 | Improve or prove |
| [eva1aprime6x6opt](problems/eva1aprime6x6opt/) | -18.10146978964996 | Review numbers |
| [ex1010-pi](problems/ex1010-pi/) | 233.0 | Improve or prove |
| [f2000](problems/f2000/) | 1810.0 | Improve or prove |
| [fastxgemm-n3r21s3t6](problems/fastxgemm-n3r21s3t6/) | 2147.0 | Improve or prove |
| [fastxgemm-n3r22s4t6](problems/fastxgemm-n3r22s4t6/) | 1150.0 | Improve or prove |
| [fastxgemm-n3r23s5t6](problems/fastxgemm-n3r23s5t6/) | 153.0 | Improve or prove |
| [genus-g61-25](problems/genus-g61-25/) | -40.0 | Improve or prove |
| [genus-sym-g62-2](problems/genus-sym-g62-2/) | -38.0 | Improve or prove |
| [ger50-17-ptp-pop-3t](problems/ger50-17-ptp-pop-3t/) | 5219.444 | Improve or prove |
| [ger50-17-trans-dfn-3t](problems/ger50-17-trans-dfn-3t/) | 3968.4334 | Improve or prove |
| [gmut-76-40](problems/gmut-76-40/) | -14169528.9091 | Improve or prove |
| [gmut-76-50](problems/gmut-76-50/) | -14171897.4814 | Improve or prove |
| [graph40-20-1rand](problems/graph40-20-1rand/) | -15 | Improve or prove |
| [graphdraw-grafo2](problems/graphdraw-grafo2/) | 67378.5 | Improve or prove |
| [graphdraw-mainerd](problems/graphdraw-mainerd/) | 38841.9999999991 | Improve or prove |
| [graphdraw-opmanager](problems/graphdraw-opmanager/) | 98309.5 | Improve or prove |
| [gsvm2rl11](problems/gsvm2rl11/) | 18121.6376441351 | Improve or prove |
| [gsvm2rl12](problems/gsvm2rl12/) | 21.90385635871968 | Review numbers |
| [gsvm2rl9](problems/gsvm2rl9/) | 7438.181021170049 | Improve or prove |
| [hgms30](problems/hgms30/) | -44338.74481265922 | Improve or prove |
| [hgms62](problems/hgms62/) | -44837.24534668375 | Improve or prove |
| [ivu06](problems/ivu06/) | 136.8149979 | Improve or prove |
| [ivu06-big](problems/ivu06-big/) | 136.612331743 | Improve or prove |
| [ivu59](problems/ivu59/) | 889.6683342400001 | Improve or prove |
| [kottenpark09](problems/kottenpark09/) | 370.0 | Improve or prove |
| [liu](problems/liu/) | 1076.0 | Improve or prove |
| [lr1dr02vc05v8a-t360](problems/lr1dr02vc05v8a-t360/) | 121524.5860054017 | Improve or prove |
| [lr1dr04vc05v17a-t360](problems/lr1dr04vc05v17a-t360/) | 248532.5315894108 | Improve or prove |
| [lr1dr12vc10v70b-t360](problems/lr1dr12vc10v70b-t360/) | 989795.604520138 | Improve or prove |
| [lr2-22dr3-333vc4v17a-t60](problems/lr2-22dr3-333vc4v17a-t60/) | -27926.19794000842 | Improve or prove |
| [milo-v12-6-r1-75-1](problems/milo-v12-6-r1-75-1/) | 1153756.39820567 | Improve or prove |
| [milo-v13-4-3d-4-0](problems/milo-v13-4-3d-4-0/) | 358152.2621937089 | Improve or prove |
| [mining](problems/mining/) | -833595653.7633708 | Improve or prove |
| [momentum3](problems/momentum3/) | 170594.3130859724 | Improve or prove |
| [n3700](problems/n3700/) | 1177075.0 | Improve or prove |
| [n3705](problems/n3705/) | 1168495.0 | Improve or prove |
| [n3707](problems/n3707/) | 1148245.0 | Improve or prove |
| [n3709](problems/n3709/) | 1169152.0 | Improve or prove |
| [n370b](problems/n370b/) | 1180058.0 | Improve or prove |
| [nag](problems/nag/) | 900.0 | Improve or prove |
| [nb10tb](problems/nb10tb/) | 13796452423.08137 | Review numbers |
| [neos-1420546](problems/neos-1420546/) | 22936.28497777 | Improve or prove |
| [neos-1420790](problems/neos-1420790/) | 3119.805057682128 | Improve or prove |
| [neos-1423785](problems/neos-1423785/) | 21893.26 | Improve or prove |
| [neos-2974461-ibar](problems/neos-2974461-ibar/) | 468906174.771 | Improve or prove |
| [neos-3355120-tarago](problems/neos-3355120-tarago/) | -11116112.21661853 | Improve or prove |
| [neos-3355323-arnon](problems/neos-3355323-arnon/) | — | First feasible |
| [neos-3603137-hoteo](problems/neos-3603137-hoteo/) | — | First feasible |
| [neos-3634244-kauru](problems/neos-3634244-kauru/) | 1398.014670518538 | Improve or prove |
| [neos-3691541-lonja](problems/neos-3691541-lonja/) | -0.02423512637 | Improve or prove |
| [neos-3695882-vesdre](problems/neos-3695882-vesdre/) | 518.0526087188509 | Review numbers |
| [neos-3754224-navua](problems/neos-3754224-navua/) | 52769.6101074 | Review numbers |
| [neos-4230265-orari](problems/neos-4230265-orari/) | 53670.01293882429 | Review numbers |
| [neos-4232544-orira](problems/neos-4232544-orira/) | 5538597.399999999 | Review numbers |
| [neos-4264598-oueme](problems/neos-4264598-oueme/) | 5756860.80881009 | Review numbers |
| [neos-4285819-pedja](problems/neos-4285819-pedja/) | 66.39348827658775 | Improve or prove |
| [neos-4292145-piako](problems/neos-4292145-piako/) | 19229.99836942454 | Review numbers |
| [neos-4531126-vouga](problems/neos-4531126-vouga/) | 13216.63396836053 | Review numbers |
| [neos-4533806-waima](problems/neos-4533806-waima/) | 4870 | Improve or prove |
| [neos-4535459-waipa](problems/neos-4535459-waipa/) | 22948588.0 | Review numbers |
| [neos-4545615-waita](problems/neos-4545615-waita/) | 6305.0 | Improve or prove |
| [neos-5041822-cockle](problems/neos-5041822-cockle/) | 5724245.704462583 | Review numbers |
| [neos-5044663-wairoa](problems/neos-5044663-wairoa/) | 4654484.555290672 | Improve or prove |
| [neos-5151569-mologa](problems/neos-5151569-mologa/) | 686717818.038609 | Improve or prove |
| [neos-5189128-totara](problems/neos-5189128-totara/) | 2669619.635233123 | Improve or prove |
| [neos-5221106-oparau](problems/neos-5221106-oparau/) | 50.47999999999979 | Improve or prove |
| [neos-5266653-tugela](problems/neos-5266653-tugela/) | 65144.08930912699 | Improve or prove |
| [neos-848198](problems/neos-848198/) | 51659.0 | Review numbers |
| [nj1](problems/nj1/) | 370.3666467488 | Improve or prove |
| [nj2](problems/nj2/) | 370.3666467487998 | Improve or prove |
| [nj3](problems/nj3/) | 370.3666467488 | Improve or prove |
| [ns1679495](problems/ns1679495/) | 2642035.189963045 | Improve or prove |
| [ns1690781](problems/ns1690781/) | -929.7106224059996 | Improve or prove |
| [ns1828997](problems/ns1828997/) | 7.99999999999967 | Improve or prove |
| [ns1849932](problems/ns1849932/) | 597.0 | Improve or prove |
| [ns1856153](problems/ns1856153/) | 34.0165195190948 | Improve or prove |
| [ns1904248](problems/ns1904248/) | 35.26253511097558 | Improve or prove |
| [ns1905797](problems/ns1905797/) | 13.59658 | Improve or prove |
| [ns2122698](problems/ns2122698/) | 68749.99988531263 | Improve or prove |
| [nsr8k](problems/nsr8k/) | 17828246.0 | Improve or prove |
| [pb-gfrd-pnc](problems/pb-gfrd-pnc/) | 8696.0 | Improve or prove |
| [pb-grow22](problems/pb-grow22/) | -449544.0 | Improve or prove |
| [polygonpack3-15](problems/polygonpack3-15/) | -55657804.17959306 | Improve or prove |
| [polygonpack4-10](problems/polygonpack4-10/) | -53594508.70758325 | Improve or prove |
| [polygonpack4-15](problems/polygonpack4-15/) | -63613643.56171419 | Review numbers |
| [polygonpack4-7](problems/polygonpack4-7/) | -51837758.96241999 | Improve or prove |
| [polygonpack5-15](problems/polygonpack5-15/) | -57934982.59153126 | Review numbers |
| [r4l4-02-tree-bounds-50](problems/r4l4-02-tree-bounds-50/) | 497771600.0 | Improve or prove |
| [ramos3](problems/ramos3/) | 186.0 | Improve or prove |
| [rfds-4-days](problems/rfds-4-days/) | -1129915.8646 | Improve or prove |
| [rmine11](problems/rmine11/) | -2508.404144 | Improve or prove |
| [rmine13](problems/rmine13/) | -3495.434776 | Improve or prove |
| [rmine15](problems/rmine15/) | -5019.008559999999 | Improve or prove |
| [rmine21](problems/rmine21/) | -10618.819696 | Improve or prove |
| [rmine25](problems/rmine25/) | -15543.100312 | Improve or prove |
| [rocII-10-11](problems/rocII-10-11/) | -11.80052120833255 | Improve or prove |
| [rocII-8-11](problems/rocII-8-11/) | -8.739845350261154 | Improve or prove |
| [rwth-timetable](problems/rwth-timetable/) | 770804.0 | Improve or prove |
| [s82](problems/s82/) | -33.79954881685328 | Improve or prove |
| [scpj4scip](problems/scpj4scip/) | 128 | Improve or prove |
| [scpk4](problems/scpk4/) | 318.0 | Improve or prove |
| [scpl4](problems/scpl4/) | 259.0 | Improve or prove |
| [scpm1](problems/scpm1/) | 540.0 | Review numbers |
| [scpn2](problems/scpn2/) | 485.0 | Improve or prove |
| [sct1](problems/sct1/) | -188.2365918595863 | Improve or prove |
| [sct5](problems/sct5/) | -228.1314544555559 | Improve or prove |
| [seqsolve1](problems/seqsolve1/) | 4277.0 | Improve or prove |
| [seqsolve2short4288](problems/seqsolve2short4288/) | 83.9999999999994 | Review numbers |
| [seqsolve3short4288excess384](problems/seqsolve3short4288excess384/) | -40207.0 | Improve or prove |
| [set3-09](problems/set3-09/) | 176497.15 | Review numbers |
| [set3-16](problems/set3-16/) | 134040.4097522878 | Improve or prove |
| [shipsched](problems/shipsched/) | 111919.8337342348 | Review numbers |
| [shs1014](problems/shs1014/) | 22671.19386227264 | Improve or prove |
| [shs1042](problems/shs1042/) | 11070.7015802402 | Improve or prove |
| [siena1](problems/siena1/) | 10338684.9 | Improve or prove |
| [sing11](problems/sing11/) | 19108302.20044156 | Review numbers |
| [sing17](problems/sing17/) | 36155955.65007154 | Improve or prove |
| [sing5](problems/sing5/) | 18778435.6074791 | Improve or prove |
| [snp-04-052-052](problems/snp-04-052-052/) | 880645913.9779229 | Review numbers |
| [snp-06-004-052](problems/snp-06-004-052/) | 1869531794.244977 | Improve or prove |
| [snp-10-004-052](problems/snp-10-004-052/) | 5906642753.448203 | Improve or prove |
| [snp-10-052-052](problems/snp-10-052-052/) | 6059084186.985547 | Improve or prove |
| [sorrell7](problems/sorrell7/) | -198.0 | Improve or prove |
| [splan1](problems/splan1/) | -194873.5213 | Improve or prove |
| [stockholm](problems/stockholm/) | 120.0 | Improve or prove |
| [supportcase22](problems/supportcase22/) | 110.0 | Improve or prove |
| [supportcase23](problems/supportcase23/) | -12160.69003057181 | Improve or prove |
| [supportcase30](problems/supportcase30/) | — | First feasible |
| [supportcase38](problems/supportcase38/) | 32559.20896638235 | Improve or prove |
| [supportcase39](problems/supportcase39/) | -1085085.091226925 | Improve or prove |
| [supportcase41](problems/supportcase41/) | 32.00076832127569 | Improve or prove |
| [t1717](problems/t1717/) | 151853.0 | Improve or prove |
| [t1722](problems/t1722/) | 108953.0 | Improve or prove |
| [tokyometro](problems/tokyometro/) | 8263.099999999999 | Improve or prove |
| [tpl-tub-ws1617](problems/tpl-tub-ws1617/) | 121064.0 | Improve or prove |
| [uccase10](problems/uccase10/) | 39133.57668760105 | Improve or prove |
| [xmas10](problems/xmas10/) | -497.0 | Improve or prove |
| [xmas10-2](problems/xmas10-2/) | -497 | Improve or prove |
| [z26](problems/z26/) | -1204.0 | Improve or prove |
| [zeil](problems/zeil/) | 1053.4485 | Improve or prove |
