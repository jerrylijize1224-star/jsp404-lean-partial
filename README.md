# JSP-000404: verified partial Lean development

## December 30, 2026 · Exact Lean results at 61 and 62 points

**Lean proves α(61) = α(62) = 5π/6 = 150°.** The theorem `sixtyone_sixtyfour_isSharpBound` covers all four sizes 61 through 64. The [proof outline](jsp404-sixtyone-exact.md) explains how a change of angular origin forces a cycle of ten strictly decreasing edge fractions. The [Lean theorem](SixtyoneExact.lean) is about arbitrary distinct points in the Euclidean plane. The value appears in [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605).

Both new equalities use only `propext`, `Classical.choice` and `Quot.sound`. The project build completed 5,407 jobs and 9,989 axiom reports. A second build of just the 15 local source modules in this package used the pinned dependencies and checked all 67 new reports. Earlier results at 33 and 34 remain computer-assisted. The general formula still requires a proof.

Download the [source package](jsp404-sixtyone-exact-20261230.tar.xz) and [checksum](jsp404-sixtyone-exact-20261230.tar.xz.sha256). Earlier entries describe progress on their respective dates.

```sh
shasum -a 256 -c jsp404-sixtyone-exact-20261230.tar.xz.sha256
tar -xJf jsp404-sixtyone-exact-20261230.tar.xz
cd jsp404-sixtyone-exact-20261230
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

## December 29, 2026 · The sharp angle at 33 points

**Computer-assisted result.** At 33 points the sharp angle is **9π/11 = 1620/11 degrees**. The [geometric proof](jsp404-thirtythree-computational.md) reduces the lower bound to 15 finite contradictions. The matching upper bound follows by deleting two points in the 35-point construction for each larger threshold. This also gives a second proof for 34 points. The numerical value is from [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). This project provides the finite argument and replayable certificates.

Together with the computer-assisted results, all 38 sharp values from 3 through 40 are covered. Lean proofs cover 36 of these values, at 3–32 and 35–40. The arguments at 33 and 34 still require formalization. The general formula remains unproved here.

Download the [replay package](jsp404-thirtythree-computation-20261229.tar.xz) and [checksum](jsp404-thirtythree-computation-20261229.tar.xz.sha256). Use Python 3.9 or newer with assertions enabled. The checks cover 28,518 local certificates, 1,200,959 input clauses and 1,302,049 reverse unit propagation steps. Replay works offline. The older entries below describe progress on their respective dates.

```sh
shasum -a 256 -c jsp404-thirtythree-computation-20261229.tar.xz.sha256
tar -xJf jsp404-thirtythree-computation-20261229.tar.xz
cd jsp404-thirtythree-computation-20261229
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work33/check_all.py
```

## December 28, 2026 · The sharp angle at 34 points

**Computer-assisted result.** The sharp angle at 34 points is **9π/11 = 1620/11 degrees**. The [geometric argument](jsp404-thirtyfour-computational.md) and [two-banded case](jsp404-thirtyfour-pair.md) use the earlier Lean results and six independently replayed finite contradictions. The target value appears in [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). This project supplies the finite argument and verification material. The new 34-point proof has not been formalized in Lean.

The exact Lean results cover 3–32 and 35–40 points. Including the 34-point computation leaves 33 points in that range. The general formula remains unproved here.

To verify the 5,216 local certificates and 542,385 proof steps, use Python 3.9 or newer with assertions enabled. The replay runs offline. Older entries below record the status on their dates.

```sh
shasum -a 256 -c jsp404-thirtyfour-computation-20261228.tar.xz.sha256
tar -xJf jsp404-thirtyfour-computation-20261228.tar.xz
cd jsp404-thirtyfour-computation-20261228
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work34/replay.py
python3 -B research/work34/outer.py
python3 -B research/work34/aligned.py
```

## December 26, 2026 · The sharp angle at 35 points is 1620/11 degrees

Lean proves **α(35) = 9π/11**. Any 35 distinct points in the Euclidean plane determine an angle at least this large. Every larger threshold admits a counterexample. The statement and its proof are in [ThirtyfiveExact.lean](ThirtyfiveExact.lean). The numerical value appears in [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). The finite reduction and its Lean implementation are project work.

All three branches now have geometric proofs linked to the actual refutations. The combined refutations use 75,668 retained input clauses and 60,347 proof steps. The full project build completed 5,400 jobs. The audit covered 9,922 declarations. The final theorem depends on `propext`, `Classical.choice` and `Quot.sound`.

The exact values for 3–32 and 35–40 are formalized in this project. The cases of 33 and 34 points and the general formula remain open here. Earlier entries below describe the status at their dates.

```sh
shasum -a 256 -c jsp404-thirtyfive-exact-20261226.tar.xz.sha256
tar -xJf jsp404-thirtyfive-exact-20261226.tar.xz
cd jsp404-thirtyfive-exact-20261226
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
export LEAN_NUM_THREADS=1
lake build
lake env lean Prize/Audit.lean
```

## December 26, 2026 · The 35-point reduction now has two cases

A hypothetical counterexample to the 35-point bound produces a realization with one of **55 cyclic layouts**, 24 occupied colors among 28, and minimum sector 3, 4 or 5. The Lean proof obtains the layout from the direction model, including the edge back to the anchor. The color, edge and order conditions all refer to a single realization.

The three propositional refutations are kernel checked. The complete geometric bridge is checked for k=5, leaving k=3,4. The numerical target is **9π/11** from [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). This update formalizes part of the finite proof. The project has no complete Lean theorem yet for 35 points or all cardinalities. The earlier [mathematical argument](ThirtyfiveComputation.md) and replay data remain available.

The full project build completed 5,391 jobs. The audit checked 9,887 declarations including 68 additions. The reported dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`. The source package contains 264 project modules and the focused audit. The two largest certificates use separately checked intermediate theorems to limit peak memory.


```sh
shasum -a 256 -c jsp404-thirtyfive-lean-20261226.tar.xz.sha256
tar -xJf jsp404-thirtyfive-lean-20261226.tar.xz
cd jsp404-thirtyfive-lean-20261226
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

## December 25, 2026 · A computer-assisted argument for 35 points

The [argument](ThirtyfiveComputation.md) gives **α(35) = 9π/11 = (1620/11)°** using the previous Lean reduction and three finite refutations. The value appears in [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). The contribution here is the finite argument and the replayable certificates.

The checker reconstructs the formulas, verifies 4,168 local exclusions and checks 142,035 reverse unit propagation steps. The geometric justification of the final encoding is given in the note. **A complete Lean derivation for 35 points remains open in this project.** The package includes the December 20 Lean development and its original verification records unchanged. The replay uses Python 3.9 or later with assertions enabled and requires no solver.

```sh
shasum -a 256 -c jsp404-thirtyfive-computation-20261225.tar.xz.sha256
tar -xJf jsp404-thirtyfive-computation-20261225.tar.xz
cd jsp404-thirtyfive-computation-20261225
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work35/independent/recheck.py
```

## December 20, 2026 · A necessary condition for 35 points

Assume every angle in a set of 35 distinct plane points is strictly below 9π/11. Lean proves that there must be one point A and ten other points B such that every ray from each B to another point makes an angle **strictly below 8π/11** with BA. See [the theorem](Sector22Anchor35.lean) and the [proof package](jsp404-thirtyfive-reduction-20261220.tar.xz).

The proof excludes two banded vertices using 46 local contradictions. In the remaining case, there must be exactly one banded vertex, ten single-arc vertices and 24 middle vertices. A coloring of 527 states with 23 colors rules out both extreme arc ranges after alignment. The package explains the geometric reduction. The exact 35-point lower bound remains open in this Lean project.

The numerical target comes from [Sendov, Theorem 4.1, p. 42](https://doi.org/10.1007/BF01874605). This update contributes the finite reductions and their formal verification. The full build passed 5,376 jobs and the audit checked 9,819 declarations. The main new theorem uses propext, Classical.choice and Quot.sound. See the [verification record](jsp404-thirtyfive-reduction-20261220-verification.json).

```sh
shasum -a 256 -c jsp404-thirtyfive-reduction-20261220.tar.xz.sha256
tar -xJf jsp404-thirtyfive-reduction-20261220.tar.xz
cd jsp404-thirtyfive-reduction-20261220
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

## December 13, 2026 · The sharp angle for 36 points is 1620/11 degrees

Every set of 36 distinct points in the Euclidean plane contains three forming an angle of at least 9π/11 (about 147.272727°). For every larger threshold there is a 36-point example with all angles below it. The numerical value comes from Theorem 4.1 of Sendov's 1995 paper. This release formalizes the 36-point case in Lean. [Final theorem](ThirtysixExact.lean) · [Verification record](jsp404-thirtysix-exact-20261213-verification.json) · [Original paper](https://doi.org/10.1007/BF01874605)

The 37-point proof leaves one possibility for a 36-point counterexample. It must have 10 single-arc vertices, 24 middle vertices and 2 five-group vertices. Use the direction between those last two vertices as zero and classify the remaining points again. At least 24 still have to fit middle patterns. A point's pattern and the two directions to it from the chosen vertices give 296 candidate triples. Lean verifies that these fall into 25 classes, with at most one point per class. The direction between any two points has to fit both patterns and both triangles with the chosen vertices. Under these constraints a checked refutation of 2,442 clauses rules out occupying 24 classes. For the reverse bound we restrict the 37-point examples at larger thresholds.

All 5,360 build jobs and 9,686 axiom reports passed. The equality and sharpness theorems use propext, Classical.choice and Quot.sound. The download includes all 233 required project modules and the pinned dependency versions. The final theorem was also rebuilt from its bundled source using cached dependencies and its audit was repeated. [Download the proof](jsp404-thirtysix-exact-20261213.tar.xz) · [SHA-256](jsp404-thirtysix-exact-20261213.tar.xz.sha256)

```sh
shasum -a 256 -c jsp404-thirtysix-exact-20261213.tar.xz.sha256
tar -xJf jsp404-thirtysix-exact-20261213.tar.xz
cd jsp404-thirtysix-exact-20261213
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

The project has now verified exact angles for 35 of the 38 cardinalities from 3 through 40. The remaining three, 33 through 35, are bounded between (2117/2645)π and (9/11)π. The arbitrary-cardinality theorem remains open in this formalization.

## December 12, 2026 · The sharp angle for 37 points is 1620/11 degrees

Every set of 37 distinct points in the Euclidean plane contains three forming an angle of at least 9π/11 (about 147.272727°). For every larger threshold there is a 37-point example with all angles below it. The numerical value comes from Theorem 4.1 of Sendov's 1995 paper. This release formalizes the 37-point case in Lean. [Final theorem](ThirtysevenExact.lean) · [Verification record](jsp404-thirtyseven-exact-20261212-verification.json) · [Original paper](https://doi.org/10.1007/BF01874605)

The middle family has at most 24 vertices. If it contained 25, its direction patterns would occupy at least 25 out of 28 colors. Lean verifies that such a selection must contain a forbidden configuration up to rotation or reflection. The argument uses 20 earlier geometric exclusions and 96 more, of which 26 use triangle directions alone and 70 also use strict inequalities between the positions of rays within sectors. The 18 stages of the counting proof finish by excluding the empty list of rows. Thus all three families together have at most 10 + 24 + 2 = 36 vertices if every angle is smaller than 9π/11. For the upper bound we restrict the 38-point counterexamples for larger thresholds.

All 5,353 build jobs and 9,666 axiom reports passed. The equality and sharpness theorems use propext, Classical.choice and Quot.sound. The download includes all 226 required project modules and the pinned dependency versions. The final theorem was also rebuilt from its bundled source using cached dependencies and its audit was repeated. [Download the proof](jsp404-thirtyseven-exact-20261212.tar.xz) · [SHA-256](jsp404-thirtyseven-exact-20261212.tar.xz.sha256)

```sh
shasum -a 256 -c jsp404-thirtyseven-exact-20261212.tar.xz.sha256
tar -xJf jsp404-thirtyseven-exact-20261212.tar.xz
cd jsp404-thirtyseven-exact-20261212
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

The project has now verified exact angles for 34 of the 38 cardinalities from 3 through 40. The remaining four, 33 through 36, are bounded between (2117/2645)π and (9/11)π. The arbitrary-cardinality theorem remains open in this formalization.

## December 9, 2026 · The sharp angle for 38 points is 1620/11 degrees

Every set of 38 distinct points in the Euclidean plane contains three forming an angle of at least 9π/11 (about 147.272727°). For every larger threshold there is a 38-point example with all angles below it. The numerical value comes from Theorem 4.1 of Sendov's 1995 paper. This release formalizes the 38-point case in Lean. [Final theorem](ThirtyeightExact.lean) · [Verification record](jsp404-thirtyeight-exact-20261208-verification.json) · [Original paper](https://doi.org/10.1007/BF01874605)

The middle family has at most 25 vertices. If it had 26 or more, the corresponding rows would occupy at least 26 of 28 colors and contain one of twenty forbidden patterns up to rotation or reflection. Twelve patterns contradict the directions around a triangle. The other eight contradict strict inequalities between edge directions within their sectors. Together with the existing bounds of ten single-arc vertices and two five-group vertices, at most 37 vertices can have all angles strictly below 9π/11. Restricting the 39-point examples gives the sharp upper bound for 38.

All 5,213 build jobs and 9,435 axiom reports passed. The equality and sharpness theorems use propext, Classical.choice and Quot.sound. The download includes all 86 required project modules and the pinned dependency versions. The final theorem was also rebuilt from its bundled source using cached dependencies and its audit was repeated. [Download the proof](jsp404-thirtyeight-exact-20261208.tar.xz) · [SHA-256](jsp404-thirtyeight-exact-20261208.tar.xz.sha256)

```sh
shasum -a 256 -c jsp404-thirtyeight-exact-20261208.tar.xz.sha256
tar -xJf jsp404-thirtyeight-exact-20261208.tar.xz
cd jsp404-thirtyeight-exact-20261208
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

The project has now verified exact angles for 33 of the 38 cardinalities from 3 through 40. The remaining five, 33 through 37, are bounded between (2117/2645)π and (9/11)π. The arbitrary-cardinality theorem remains open in this formalization.

## December 4, 2026 · The 39-point angle is exactly 1620/11 degrees

Every set of 39 distinct planar points contains three forming an angle of at least 9π/11 (147.272727…°). For every strictly larger threshold there is a 39-point configuration with all angles below it. The value appears in Theorem 4.1 of Sendov's 1995 paper. This release gives a Lean proof for the 39-point case. [Final theorem](ThirtynineExact.lean) · [Verification record](jsp404-thirtynine-exact-20261204-verification.json) · [Paper](https://doi.org/10.1007/BF01874605)

The new step lowers the maximum number of middle-family points from 27 to 26. Twenty-seven would force one of 44 copies of a seven-row pattern. That pattern forces the edge directions around a triangle into a single half-open semicircle. The three families together can contain at most 10 + 26 + 2 = 38 points. Restricting the earlier 40-point counterexamples gives the matching upper bound for 39.

The full project passed 5,181 build jobs and 9,380 axiom reports. The sharpness and equality theorems depend on propext, Classical.choice and Quot.sound. The archive contains all 54 project modules needed for this result and pins Lean and mathlib. Its entry point was tested with compiled dependency modules cached. The generators reproduce the proof tables and certificate byte for byte. [Download the proof](jsp404-thirtynine-exact-20261204.tar.xz) · [SHA-256](jsp404-thirtynine-exact-20261204.tar.xz.sha256)

```sh
shasum -a 256 -c jsp404-thirtynine-exact-20261204.tar.xz.sha256
tar -xJf jsp404-thirtynine-exact-20261204.tar.xz
cd jsp404-thirtynine-exact-20261204
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

Among the 38 cardinalities from 3 through 40, 32 now have exact values in this project. For 33 through 38 the verified interval is [(2117/2645)π, (9/11)π]. The classification for arbitrary cardinalities remains unproved here.

## November 26, 2026 · The 40-point angle is exactly 1620/11 degrees

Every set of 40 distinct points in the Euclidean plane contains three forming an angle of at least 9π/11 (about 147.272727°). For every larger threshold a 40-point configuration has all angles below it. The numerical value appears in Sendov's 1995 classification. This release gives a Lean proof for the 40-point case. [Final theorem](FortyExact.lean) · [Verification record](jsp404-forty-exact-20261126-verification.json) · [Paper](https://doi.org/10.1007/BF01874605)

The proof sorts vertices into three families using 22 direction sectors. If all angles were strictly below 9π/11, those families could contain at most 10, 27 and 2 points, respectively. Their total would be at most 39. The existing three-cluster construction gives the matching upper bound.

The standalone download includes all 41 project modules that this proof uses, pinned Lean and mathlib versions, and reproducible finite tables. All 41 modules rebuilt with an empty project build directory using the pinned mathlib cache. The full project passed 5,171 build jobs and 9,098 axiom reports. The final equality and sharpness theorem depend on propext, Classical.choice and Quot.sound. [Download the standalone proof](jsp404-forty-exact-20261126.tar.xz) · [SHA-256](jsp404-forty-exact-20261126.tar.xz.sha256)

With Elan and Git installed, download the archive and checksum file and run the following commands.

```sh
shasum -a 256 -c jsp404-forty-exact-20261126.tar.xz.sha256
tar -xJf jsp404-forty-exact-20261126.tar.xz
cd jsp404-forty-exact-20261126
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```

The exact values for all 30 cardinalities from 3 through 32 were established in earlier releases. For 33 through 39 the verified interval is [(2117/2645)π, (9/11)π]. The 40-point lower bound also narrows the interval for 41 through 62 to [(9/11)π, (5/6)π]. The equality at 63 and 64 is 150°. The general classification remains unproved in this project. [Earlier 21-point release](https://github.com/jerrylijize1224-star/jsp404-lean-partial/commit/bef88f5e55a6076426588494146d0ef4eedd020f)

## November 24, 2026 · The 21-point angle is exactly 144°

Every set of 21 distinct points in the Euclidean plane contains three that form an angle of at least 144°. For every larger angle, there is a 21-point configuration whose angles are all smaller. The same sharp bound holds from 21 through 32 points. This verifies the last missing case among the 30 cardinalities from 3 through 32 in this project.

Sendov gives the numerical classification in Theorem 4.1 of his 1995 paper. This release contributes a Lean proof for these finite cases. The statement for arbitrary cardinalities remains open in this development. [Paper](https://doi.org/10.1007/BF01874605) · [Final Lean proof](TwentyoneExact.lean) · [Verification record](jsp404-twentyone-exact-20261124-verification.json)

The lower bound excludes 21 points with every angle below 144°. At most nine points can be of the one-arc type. Twelve points of the three-arc type would contain a forbidden core. Lean checked 93 new geometric exclusions and all 125,970 choices of twelve among twenty labels. The five-level binary construction gives the matching upper bound.

### Download the checked proof

[Part 1](jsp404-twentyone-exact-20261124.tar.xz.part01) · [Part 2](jsp404-twentyone-exact-20261124.tar.xz.part02) · [Part 3](jsp404-twentyone-exact-20261124.tar.xz.part03) · [Part 4](jsp404-twentyone-exact-20261124.tar.xz.part04) · [Part 5](jsp404-twentyone-exact-20261124.tar.xz.part05) · [Part 6](jsp404-twentyone-exact-20261124.tar.xz.part06) · [Part 7](jsp404-twentyone-exact-20261124.tar.xz.part07) · [Part 8](jsp404-twentyone-exact-20261124.tar.xz.part08) · [Part 9](jsp404-twentyone-exact-20261124.tar.xz.part09)

The nine parts contain one archive with 3,712 files, including source, certificate inputs, the pinned dependency versions, and verification logs. Download all parts and both checksum files to the same directory. [Part checksums](jsp404-twentyone-exact-20261124.parts.sha256) · [Archive checksum](jsp404-twentyone-exact-20261124.tar.xz.sha256)

```sh
shasum -a 256 -c jsp404-twentyone-exact-20261124.parts.sha256
cat jsp404-twentyone-exact-20261124.tar.xz.part0[1-9] > jsp404-twentyone-exact-20261124.tar.xz
shasum -a 256 -c jsp404-twentyone-exact-20261124.tar.xz.sha256
tar -xJf jsp404-twentyone-exact-20261124.tar.xz
```

The two earlier finite-cover proofs remain available. [November 23 checkpoint](https://github.com/jerrylijize1224-star/jsp404-lean-partial/commit/83fd6a899c0ec6262c6bd9a8355fdbf2f2d1087d) · [LRAT proof](jsp404-twelve-label-cover-20261123.tar.xz) · [Bit-mask proof](jsp404-twelve-label-masks-20261123.tar.xz)

### Earlier 22-point download

[Part 1](jsp404-twentytwo-exact-20261118.tar.xz.part01) · [Part 2](jsp404-twentytwo-exact-20261118.tar.xz.part02) · [Part 3](jsp404-twentytwo-exact-20261118.tar.xz.part03) · [Part checksums](jsp404-twentytwo-exact-20261118.parts.sha256) · [Archive checksum](jsp404-twentytwo-exact-20261118.tar.xz.sha256)

Download the three numbered parts into one directory. Together they contain the 1,628 files of the checked source snapshot. On macOS or Linux:

```sh
cat jsp404-twentytwo-exact-20261118.tar.xz.part01 jsp404-twentytwo-exact-20261118.tar.xz.part02 jsp404-twentytwo-exact-20261118.tar.xz.part03 > jsp404-twentytwo-exact-20261118.tar.xz
shasum -a 256 jsp404-twentytwo-exact-20261118.tar.xz
tar -xJf jsp404-twentytwo-exact-20261118.tar.xz
```

Expected SHA-256 of the joined archive: `3de08cfa6d518e796c72b51f8d262bdc840d0f1ddba90ea3af49b0c8e342ae98`. Source paths below are inside that archive. The earlier 23-point snapshot remains available.

Snapshot date: 2026-11-24. **This is not a complete solution or an award claim.**

This project formalizes parts of JSP-000404 / Erdős 504, Blumenthal's
maximum-angle problem, in Lean 4 with mathlib. The arbitrary-cardinality
classification remains the unproved proposition `Prize.JSP404.SendovClaim`.

## Exact ordinary value for twenty-one points

For arbitrary finite planar sets this snapshot proves **alpha(21)=4*pi/5=144 degrees**, with the sharp bound throughout **21 through 32**. All ordinary cardinalities from **3 through 32** are now exact. Every configuration below 144 degrees has at most nine one-arc and eleven three-arc points. The lower bound uses 93 new checked exclusions and an LRAT/semantic cover of all 125,970 twelve-label sets; the five-level binary construction supplies the matching upper bound. See research/jsp404-twentyone-exact.md. The general SendovClaim remains unproved; the following earlier checkpoints are historical.

## Retained exact value for twenty-two points

This snapshot proves **alpha(22)=4*pi/5=144 degrees**, and `IsSharpBound` for **22<=N<=32**, for arbitrary finite planar point sets. The bound does not assume convexity, general position or attainment. With every angle below 144 degrees there can be at most nine one-arc points and twelve three-arc points. The latter bound follows from 24 new checked core exclusions, earlier exclusions, and a kernel-checked cover of all 77,520 thirteen-type sets. The existing binary planar construction supplies the matching upper bound. See `research/jsp404-twentytwo-exact.md`. The following checkpoints describe earlier stages; only 21 remains unresolved among ordinary sizes 3 to 32. This is a formalization of a value from Sendov's classification; no novelty claim is made.

## Retained exact value for twenty-three points

This snapshot proves **alpha(23)=4*pi/5=144 degrees**, with full `IsSharpBound`
for **23<=N<=32**, on the original arbitrary finite planar configurations.
No general-position, convexity, rational-coordinate or realizability hypothesis
has been added. Values for **21 and 22** remain in **[140,144] degrees**;
the arbitrary-cardinality `SendovClaim` remains unproved.

Fourteen new shared-direction core certificates supplement the previously
checked seven-type core and the existing pairwise cores. Proved type preimage
transports assemble a pool of 251 exclusions. The kernel checks 120 groups of
witnesses covering all 38,760 omission sextuples. Hence fourteen shared
three-arc rows are impossible, giving capacity thirteen. The single-arc
capacity nine gives a total of at most 22 below 144 degrees. The existing
five-level binary planar construction supplies the matching sharp upper bound.

Reflection first uses one common interior perturbation, preserving types and
all necessary conditions. Only the finite type maps and exclusion transport
are used; the perturbed model transformations are not claimed to form a strict
group action. Source constraints, non-strict membership lower bounds, semantic
CNF support checks, mixed difference cycles and RUP-only LRAT refutations are
checked by Lean. Z3 4.15.4 and CaDiCaL 2.1.2 are discovery tools, not premises.

The 97 new modules contain 532 audited declarations, predominantly checks and
assembly of one finite proof task. These are not 532 independent mathematical
results. The known numerical target is part of Sendov's classification; no
mathematical novelty, first formalization or priority claim is made.
The five larger certificates are split into Data, Checks, Lrat and final
exclusion stages. Core09 stores its formula definitions in Data; Core10 through
Core13 use sequential modules containing up to 1024 formula definitions apiece.
This bounds memory use by changing module units and making formula constants
visible across their modules. The specification, checker rules, final theorems
and mathematical conditions are unchanged. Core11 through Core13 additionally
batch generated commands through `CertificateBatch.lean`, omitting per-declaration
editor information. Every enclosed command still uses Lean's ordinary command
elaborator and usual kernel checks. Reproduction records cover every certificate
source module and the helper's bytes and hash.
See `research/jsp404-twentythree-exact.md` and the saved reproduction records.

The retained checkpoint descriptions below are historical. Their then-current
unresolved ranges are superseded by this section and the current summary near
the end of this document.

## Retained exact value for twenty-four points

Fifteen distinct canonical types leave five of twenty labels unused, giving
15504 increasing omission tuples. Lean checks 387 concrete contradiction cores
and an explicit witness table covering every tuple. The continuous-model bridge
therefore excludes fifteen compatible three-arc rows. A lightweight copy of
the finite specification is proved equal to the original by `rfl`.

`ThreeArcOrderDagCertificate.lean` proves the shared-node checker sound. Each
node records the strict inequalities it requires. Cycle nodes close a nonempty
strict cycle. At a branch, every allowed option has a checked child with a
smaller index, and the child's requirements follow from the parent's requirements
and that option. The root requirements follow from the selected rows' widths.
The sorted-sublist implementation of the local requirement test has its own
soundness lemma, valid for arbitrary input orderings.

The 387 certificates contain 37867 nodes and 712405 required-edge references.
Balanced-tree lookup retrieves node references, and acceptance checks every stored node.
Large certificate constants are transparent noncomputable definitions, so kernel
reduction uses their full values. Each of the 387 individual acceptance checks
uses `decide +kernel`; `all_accepted` assembles them.
Shared constants represent 240 edges, 60 variables and 20 labels. The saved
input and standard-library renderers reproduce all three generated Lean files.

The three-arc capacity fourteen and single-arc capacity nine bound every finite
planar configuration whose angles are all below 144 degrees by 23 points.
The binary construction supplies the matching upper bound. Thus
**alpha(24)=4*pi/5=144 degrees**, with full `IsSharpBound` for 24<=N<=32.
The result uses the original target on arbitrary finite planar configurations.

Eight new modules contain 563 audited theorems, predominantly finite checks and
their assembly. Values for 21 through 23 points lie in **[140,144] degrees**.
Full `SendovClaim` remains unproved. See `research/jsp404-twentyfour-exact.md`.

## Retained exact value for twenty-five points

Sixteen distinct canonical types leave four of the twenty types unused.
There are 4845 increasing quadruples of omitted labels. Lean checks 167
concrete strict-order certificates, each on a subset of the twenty types.
An explicit witness table assigns one contradictory subset to each quadruple.
The 190 checks for the first two omissions establish all table entries needed
by the coverage theorem. The model restriction lemma transfers each subset
contradiction to the corresponding sixteen active labels.

The certificates contain 9453 nodes and have at most 124 nodes per core.
The standard-library renderer reproduces the three generated Lean files
from the saved concrete certificates. The kernel validates the resulting
certificates and coverage proof.

The three-arc capacity is at most fifteen. Together with the single-arc
capacity nine this bounds configurations with all angles below 144 degrees
by 24 points. The binary construction supplies the matching upper bound.
Thus **alpha(25)=4*pi/5=144 degrees**, with full `IsSharpBound` for 25<=N<=32.
The result applies to arbitrary finite planar configurations.

The preceding snapshot added seven Lean modules and 391 audited theorems. Most of the
new declarations check or assemble the two finite verification tasks.
At that stage values for 21 through 24 points lay in **[140,144] degrees**. The full
`SendovClaim` remains unproved. See `research/jsp404-twentyfive-exact.md`.

## Retained result: the exact twenty-six-point value is 144 degrees

`ThreeArcSixteen.lean` excludes seventeen pairwise antipodally compatible
continuous three-arc rows strictly below 144 degrees. The existing canonical
types and strict-order specification are reused unchanged. Seventeen distinct
rows leave exactly three of twenty types unused, giving 1140 missing triples.
`ThreeArcOrder17Checks.lean` checks every certificate inside the Lean kernel;
the generalized real-model connection and sorted missing-set bridge are proved
in `ThreeArcOrderModelGeneral.lean`.

The untrusted standard-library generator removes redundant branches, exporting
19498 nodes and 5051 cycle leaves, with at most 87 nodes per case and depth 26.
Pruning does not change the proved checker or its rules. The complete generator
independently reproduces the data and check source byte for byte.

Combined with the existing single-arc capacity nine, the improved three-arc
capacity sixteen bounds every ordinary planar configuration whose angles are
all below 144 degrees by 25 points. The existing binary construction supplies
the matching upper bound. Thus **alpha(26)=4*pi/5=144 degrees**, with full
`IsSharpBound` for 26<=N<=32. The only new ordinary value in this snapshot is
26; values 27 through 32 were already exact. No convexity, general-position,
realizability, or extremum-attainment hypothesis is added.

Five new modules contain 1174 audited theorems. Of these, 1140 check individual
finite cases of one exclusion and 21 assemble those checks; they do not represent
1140 independent mathematical discoveries. At that stage N=21 through 25 remained in
**[140,144] degrees**. Full `SendovClaim` is unproved. See
`research/jsp404-twentysix-exact.md`. No new literature or global repository
priority search was made; no novelty or priority claim is made.

## Retained result: the exact twenty-seven-point value is 144 degrees

`ThreeArcSeventeen.lean` proves that any pairwise antipodally compatible
continuous three-arc family strictly below 144 degrees has at most seventeen
rows. Canonicalization uses only periodic translation and cyclic renaming;
the integer parts of the three scaled starts then have twenty explicit types.
Eighteen distinct rows would leave exactly two of these twenty types unused,
giving 190 possible missing pairs.

`ThreeArcFractionOrder.lean` converts the necessary width and intersection
conditions into strict orders of fractional parts, including every possible
arc choice and the two possible periodic shifts. `ThreeArcOrderCertificate.lean`
proves a generic proof-tree checker sound: every branch covers all options,
and every accepted leaf closes a nonempty strict-order cycle.
`ThreeArcOrderChecks.lean` verifies all 190 cases inside the Lean kernel.
The finite tables, real-model connection, and missing-pair cardinality bridge
are proved separately; no solver result or assumed normalization is trusted.

The exported certificates contain 4947 nodes and 506 cycle leaves, with at
most 36 nodes per case and depth at most 27. The standard-library-only Python
generator is untrusted; it reproduces both Lean data/check files byte for byte.
This reproduction is recorded separately from the kernel proofs.

Combined with the existing single-arc capacity nine, the improved capacity
seventeen bounds every ordinary planar configuration with all angles below
144 degrees by 26 points. The existing binary construction provides the
matching upper bound. Thus **alpha(27)=4*pi/5=144 degrees**, with full
`IsSharpBound` for 27<=N<=32. The only new ordinary value is 27; 28 through 32
were already exact. No convexity, general-position, realizability, or
extremum-attainment hypothesis is added to the original problem.

Eight new modules contain 241 audited declarations; 190 of these check the
individual finite cases of one exclusion, not independent mathematical results.
At that stage N=21 through 26 remained in **[140,144] degrees**; full `SendovClaim` is unproved.
See `research/jsp404-twentyseven-exact.md`. No new literature or global repository
priority search was made, and no novelty or priority claim is made.

## Retained result: the exact twenty-eight-point value is 144 degrees

`ThreeArcEighteen.lean` proves a capacity of eighteen for every pairwise
antipodally compatible three-arc family strictly below 144 degrees.
After scaling directions by 5/9, every needed constraint is a strict integer
difference bound. Tie-broken fractional ranks compress 57 endpoints into
57 distinct residues, preserving those bounds with uniform slack. The new
abstract family has diameter 681/95 in the original units; no planar
realizability of this compressed family is needed or asserted.

A common one-sector rotation becomes exactly 57 discrete single-row mask
changes. With nineteen occupied masks among twenty types, each change swaps
one row with the unique empty slot, giving an odd permutation. At the end,
the twenty masks undergo an even rotation. Both the finite rotation sign
and the abstract swap argument are checked by the Lean kernel. This
contradiction excludes nineteen rows, without an assumed general-position
perturbation or an unverified solver certificate.

`TwentyeightExact.lean` combines the capacity eighteen with the existing
single-arc capacity nine: any finite ordinary planar configuration whose
angles are all below 144 degrees has at most 27 points. The existing binary
construction supplies the matching upper bound, proving
**alpha(28)=4*pi/5=144 degrees** and full `IsSharpBound` for 28<=N<=32.
Values 29 through 32 were already exact. No convexity, general-position,
realizability, or extremum-attainment hypothesis is added to the target.

That preceding snapshot added sixty-four audited theorems in seven modules.
At that stage N=21 through 27 remained in **[140,144] degrees**; full `SendovClaim` is unproved.
See `research/jsp404-twentyeight-exact.md`. The former parity plan was completed in that snapshot; the eighteen-mask
order route was then unproved and is completed by the new result above. No new external literature or
priority search was made, and no novelty claim is made.

## Retained result: the exact twenty-nine-point value is 144 degrees

`ThreeArcNineteen.lean` excludes saturation of the twenty ten-sector masks.
First widen d slightly to d'<36/5; the resulting slack preserves pairwise
antipodal intersections under a small translation of one row. Translate
all rows so the first row starts at zero, then move only that row slightly
left. Its mask changes: the old mask contains sector 4 and the new mask
contains sector 9, which are antipodes. The other nineteen masks stay fixed.
If twenty rows existed, they would fill all twenty types, forcing the
changing mask to stay fixed, a contradiction. Boundary crossings of the
other two starts do not require any genericity assumption.

`ThreeArcPerturb.lean` verifies stability of the interval witnesses and
`ThreeArcMaskEvent.lean` proves the mask-change argument.
`TwentynineExact.lean` combines the improved three-arc capacity nineteen
with the existing single-arc capacity nine. Every finite ordinary planar
configuration whose angles are all below 144 degrees has at most 28 points.
The existing binary construction gives the matching upper bound, proving
**alpha(29)=4*pi/5=144 degrees** and full `IsSharpBound` for 29<=N<=32.
No convexity, general-position, or realizability hypothesis is added.

That preceding snapshot added fourteen audited theorems in four modules.
At that stage N=21 through 28 remained
in **[140,144] degrees**; full `SendovClaim` is unproved.
See `research/jsp404-twentynine-exact.md`. The parity route was recorded as unproved at that stage and is completed
by the new result above.
No new external search or novelty/priority claim is made in this snapshot.

## Retained result: the exact thirty-point value is 144 degrees

`ThreeArcTwenty.lean` proves a uniform capacity of twenty for antipodally
compatible three-arc covers below 144 degrees. Quantizing each direction
into ten sectors assigns each row one of twenty explicit masks; none contains
an antipodal pair. Opposite directions along an edge force different vertices
to have different masks. All finite checks use `decide +kernel`.

`ThirtyExact.lean` combines this with the existing single-arc capacity nine:
a finite ordinary planar configuration with all angles below 144 degrees
has at most 29 points. Thus every N>=30 configuration has an angle at least
144 degrees. The existing binary construction supplies the matching upper
bound for N<=32, proving full `IsSharpBound` for 30<=N<=32 and
**alpha(30)=4*pi/5=144 degrees**. Values 31 and 32 were already covered by
the earlier infinite families. No general-position, convexity, or
realizability hypothesis is added to the original target.

That preceding snapshot added fourteen audited theorems in two modules.
At that stage N=21 through 29 remained in **[140,144] degrees**; full `SendovClaim` is still unproved.
See `research/jsp404-thirty-exact.md` for the proof and exploration limits.
The logs also retain a rationally checked 20-point abstract direction model
and a 13-row pairwise three-arc model; neither asserts planar realizability.
The 21-point support-edge search (120 seconds) and the 12-three-arc ordered
search (90 seconds) timed out. Support-edge normalization is exploratory,
not a Lean assumption or a dependency of the new exact-value proof.

The following dated/retained accounts describe earlier milestones. Their
old 21-through-30 intervals are superseded at N=24 through 30 by the results above.

## Retained result: ordered forward-direction inequalities

`OrderedDirection144.lean` proves that any finite ordinary planar configuration
whose angles are all below 144 degrees yields an ordered direction model. A
nonzero complex similarity makes a projection injective, and sorting that
projection puts every forward direction in the open half-circle (0,9).
Neither injectivity of a specified projection nor general position is added
as a hypothesis on the original problem.

For every i<j<k, write u=q(i,j), v=q(i,k), w=q(j,k). The model proves strict
betweenness (u<v<w or w<v<u), endpoint differences at most d, and
|u-w| at least 9-d, for one common 6<=d<36/5. The exact strict difference
inequalities used by the search are also proved in Lean. These conditions
are necessary; sufficiency for actual planar realizability is not claimed.

That earlier module added 11 theorems without a new exact numerical value:
at that stage N=21 through 30 remained in **[140,144] degrees**. The direct 21-point search
timed out at 180 seconds. Incremental search exhausted a 120-second total
budget while checking 20 points; it did not reach 21. Its intermediate SAT
reports are not independently checked certificates. Final 10-point control
models in both search modes passed independent exact-rational checks.
These controls are abstract direction models, not claims about alpha(10).

See `research/jsp404-ordered-directions-144.md` for the complete scope and
recorded search limits. The unresolved step remains a uniform capacity proof
or a complete independently verified exclusion certificate.

## Retained result: a uniform planar reduction below 144 degrees

The finite one-arc/three-arc classification now holds for `6 <= d < 36/5`
on the circle of period 18, extending its previous `d < 7` range. Four existing
classification theorems have stronger statements; their old 140-degree uses
remain valid.

`ContinuousOneArc144.lean` proves that any antipodally compatible single-arc
family in this range has at most nine members. The argument uses strict
separation greater than 9/5 and nine anchored half-open bins.

`PlanarReduction144.lean` connects this to every finite ordinary planar
configuration with all distinct-point angles strictly below `4*pi/5`.
It constructs a model retaining reverse-edge relations, circular diameter,
triangle orientation consistency, and selected one-arc/three-arc covers.
At most nine covers can be single arcs. Consequently,
`twelve_three_covers_of_plane_counterexample` proves that **any counterexample
with at least 21 points must yield a model with at least twelve selected
three-arc vertices**. No general-position or convexity hypothesis is added.

The preceding reduction snapshot added ten theorems in two modules. This is a uniform necessary-condition
reduction, not an exclusion of the remaining model class. Selected cover types
are not claimed to be a geometric convex-hull/interior partition. The model
conditions are not asserted sufficient for planar realizability.
At that earlier stage the proved interval for N=21 through 30 was **[140,144] degrees**.
A 12-three-arc direction search with all 220 triangle constraints timed out
at 60 seconds; it supplies neither a model nor an exclusion proof.
See `research/jsp404-planar-reduction-144.md` for the argument and scope.

## Retained result: triangle constraints and a fixed-candidate exclusion

`TriangleDirection.lean` proves that directions of three actual complex-plane
edges satisfy one of two consistent orientation branches. It derives a nonzero
determinant from three angles strictly below pi, so no general-position
hypothesis is added. Independent period shifts and representatives in [0,18)
are included.

`Fixed144TriangleObstruction.lean` then excludes rows 7, 9, 10 (zero-based) of
the exploratory 21-row model with diameter 43/6. The three edge directions
must respectively lie in `[47/3,497/30]`, `[83/5,499/30]`, and `[64/5,77/6]`.
These intervals contradict both triangle orientation branches. All periodic
cases and rational inequalities are kernel-checked; the solver's UNSAT output
is not imported. `no_complex_triangle` states the resulting geometric exclusion
with its six explicit arc-membership conditions.

The preceding snapshot added 19 audited theorems in these two modules. This is a proof of a necessary
geometric constraint and the exclusion of **one fixed candidate**, not a proof
of 144 degrees for 21 points. The verified interval for every N=21 through 30
remains **[140,144] degrees**.

A separate variable-row search for nine single arcs and twelve triple arcs,
including all 1330 triangle constraints, returned unknown (60-second timeout).
It is neither a proof nor a counterexample, and other partitions were not tested.
See `research/jsp404-144-next-step.md` for exact data and coverage.
No mathematical novelty or priority claim is made.

## Retained result: exact 140 degrees for 17 through 20 points

The new proof establishes, for the original ordinary planar definitions,

`alpha 17 = alpha 18 = alpha 19 = alpha 20 = 7*pi/9 = 140 degrees`.

`guaranteedAngle_seven_pi_ninths` gives the lower bound for every `N >= 17`.
`seventeen_twenty_isSharpBound` proves full sharpness for `17 <= N <= 20`,
including counterexamples at every strictly larger angle. No convexity,
general-position, or direction-model realizability hypothesis is added.

The preceding verified interval for alpha 17 was `[4320/31, 140]` degrees.
This proof closes the entire remaining `20/31`-degree gap. The value is
Sendov's classical mathematical result, not a claimed new numerical discovery.
The full JSP-000404 classification remains incomplete.

## Proof route for the retained 140-degree result

1. A continuous single-arc family below 140 degrees has capacity eight,
   by a strict circular separation and anchored half-open-bin argument.
2. Every finite direction set with the required circular diameter is covered
   by a single arc or three explicitly defined arcs. Periodic lifts, empty
   sets, and all interval boundary cases are included in the proof.
3. The previous continuous three-arc exclusion theorem gives capacity eight
   for the second family. It uses rank compression of 27 coordinates and the
   previously kernel-checked 62-sector nonarc certificate.
4. The two capacities give sixteen for antipodally consistent direction
   assignments. Complex arguments and mathlib angle identities transfer this
   result to arbitrary finite planar point sets. A uniform strict angle cap
   is derived from the finite set of triangle angles.
5. The existing first-band planar construction supplies the matching upper
   bound and sharpness for seventeen through twenty points.

Main modules and declarations (namespace `Prize.JSP404`):

| Module | Main declarations |
| --- | --- |
| `ContinuousOneArc.lean` | `ContinuousOneArc.Model.card_le_eight` |
| `ContinuousDirectionClassification.lean` | `ContinuousDirection.classification` |
| `ContinuousDirectionCapacity.lean` | `ContinuousDirection.card_le_sixteen_of_assignment` |
| `SeventeenTwentyExact.lean` | `guaranteedAngle_seven_pi_ninths`, `seventeen_twenty_isSharpBound`, `alpha_seventeen`, `alpha_eighteen`, `alpha_nineteen`, `alpha_twenty` |

The preceding snapshot added 26 audited theorems in these four modules. The final module's
import closure contains 94 local modules and mathlib, without the external
nine- or eleven-point certificates. See
`research/jsp404-seventeen-twenty-exact.md` for the argument and scope.

## Retained results and remaining work

The exact numerical cases include every ordinary size from 3 through 32, powers of two (exponent at least two), and one below powers of two (exponent at least three). The arbitrary-cardinality SendovClaim has not been formalized.

## Verification and reproduction

The full local build completed 5166 jobs. All 9068 ordered axiom reports match the audit source; 137 are axiom-free. The actual axiom union is Classical.choice, Quot.sound, propext. Source and log hashes are in research/logs/jsp404-shared21-verification.json.

Pinned Lean: `leanprover/lean4:v4.34.0`.
Pinned mathlib: `5ed2965256430c3649e86755f9576b54eca72435`.
Transitive revisions are recorded in `lake-manifest.json`.

Install [elan](https://lean-lang.org/install/) and run in the extracted project:

```sh
python3 scripts/prepare_nine_certificate.py
python3 scripts/prepare_eleven_certificate.py
lake exe cache get
python3 scripts/build_nine_certificate.py
python3 scripts/build_eleven_certificate.py
python3 scripts/build_sector44_certificate.py
python3 scripts/build_sector62_certificate.py
lake build
lake env lean Prize/Audit.lean
```

Local verification uses `./scripts/lake.sh build` and
`./scripts/lake.sh env lean Prize/Audit.lean`. The included logs are
`verification/build.log` and `verification/axioms.log`; external certificate
build logs are retained in their verification subdirectories.
The project uses no `sorry`, `admit`, added axioms, or `native_decide`.
`MANIFEST.sha256` records snapshot contents. This is a local checked build,
not an independent external review or a claimed fresh-machine rebuild.

## Attribution and search limits

- Bl. Sendov, *Minimax of the angles in a plane configuration of points*,
  Acta Mathematica Hungarica 69 (1995), 27–46:
  [DOI](https://doi.org/10.1007/BF01874605),
  [public volume](https://real-j.mtak.hu/7467/).
- Bl. Sendov, *Compulsory configurations of points in the plane*,
  Fundamentalnaya i Prikladnaya Matematika 1:2 (1995), 491–516:
  [Math-Net](https://www.mathnet.ru/eng/fpm81).
- The retained nine-point result reuses zilan520's
  [PR #100](https://github.com/TheJustinSunPrize/awards/pull/100), pinned at
  `d869ab901722fab0b2d980b38b7bd958cf52c128` (59 unchanged source modules).
- The retained eleven-point result reuses hit1190100321's
  [PR #647](https://github.com/TheJustinSunPrize/awards/pull/647), pinned at
  `2d0c118ba083a5a75609e8dd586e7a478b4a6dab` (368 unchanged source modules).
  These closures were rebuilt with `--trust=0`; their locks remain included.
  They are not dependencies of the new 17–20 proof.

This is a formalization contribution in the project owner's Codex-assisted
session, not a claim of sole manual authorship, mathematical novelty,
priority, first formalization, or prize eligibility. No fresh literature,
award-status, or competing-submission search was performed for this snapshot.
Historical source-access and search coverage are recorded in `research/`.
Third-party source snapshots and toolchains are fetched via pinned dependencies
and are not bundled. The root also retains an unchanged JSP-000628 auxiliary
module; no complete result for that problem is claimed.

## Publication

This snapshot is prepared for the project owner's repository, not as a complete
prize submission. Sealed archives retain the publication notes written before
their upload; later fixed commits are recorded separately in
`research/jsp404-publication.md` and repository history.
