# A computer-assisted proof of the sharp angle at 33 points

**Claim.** Among any 33 distinct points of the Euclidean plane there is an angle of at least $9\pi/11$ determined by three of them. Every larger proposed lower bound fails. Hence

$$
\alpha(33)=\frac{9\pi}{11}=\left(\frac{1620}{11}\right)^\circ.
$$

The value is given by Bl. Sendov, [*Minimax of the angles in a plane configuration of points*](https://doi.org/10.1007/BF01874605), Acta Math. Hungar. 69 (1995), Theorem 4.1, p. 42. The project previously consulted the English and Russian papers. This note gives a finite argument for this particular cardinality. No further priority search was made. The argument uses the [earlier Lean source package for 35 points](https://github.com/jerrylijize1224-star/jsp404-lean-partial/blob/25e181c7f793caa03e9f647b7520d152d99583f9/jsp404-thirtyfive-exact-20261226.tar.xz) and reuses two checking modules from the [34-point computation](https://github.com/jerrylijize1224-star/jsp404-lean-partial/commit/2705536a5a1e39c1c47a303dfa33bb46bcde4eae). The proof below does not require the 34-point conclusion.

For the upper bound, fix any threshold strictly above $9\pi/11$. The Lean theorem `thirtyfive_isSharpBound` gives a 35-point set with every angle below that threshold. Delete two points. It remains to prove the lower bound. Once proved, it also gives the lower bound at 34 by taking any 33-point subset. Deleting just one point in the upper-bound construction gives sharpness at 34.

## 1. Exhausting the geometric possibilities

Use units of $\pi/11$. Suppose that every angle is strictly less than 9. Three collinear points would give an angle of 11, so all triangles are nondegenerate. A directed edge has a label $d$ modulo 22 given by its half-open direction bin $[d,d+1)$ and a fractional part in $[0,1)$. Reversal adds 11 modulo 22 and preserves the fraction. We may rotate or reflect the configuration and form the labels afresh. The direction model in `Sector22Angles.lean` applies to these Euclidean directions.

A mask is a set of allowed labels for all outgoing rays at a vertex. The files below use the masks in `Sector22Finite.lean`. The seven middle masks each have 22 rotations, numbered 0 through 153 in blocks of 22. Arc row $154+d$ allows the ten labels from $d$ to $d+9$ inclusive. These rows all exclude opposite pairs, so two different points cannot use the same row.

* An arc vertex is precisely a convex hull vertex. By `Model.arc_iff_window`, the outgoing rays at an arc vertex are contained in a cone of width strictly less than 9, which makes it extreme. At a hull vertex the interior angle is less than 9 and contains all the outgoing rays. Use the outgoing edge in counterclockwise hull order as the initial ray of this cone. Its bin is an occupied **start**. If $h$ is the number of hull vertices, their exterior turns are greater than 2 and sum to 22, so $h\le10$. Consecutive starts are separated by at least two bins.
* Call a point **banded** if all angles there belong to $[0,1)\cup(4,5)\cup(8,9)$. At most two points are banded. Indeed three angles in those bands cannot sum to 11, as their sum belongs to $[4j,4j+3)$ for some integer $j$ (`triangle_not_banded`).
* Count only the **interior** banded points in $b$. Set them aside, even if they could take middle rows. Both $b$ and $h$ are invariant under isometries. Every other interior point admits a middle row in every orientation. This follows from `Model.classify` and `Model.star_band`, since a star would make it banded. Choose one such row per point. By `Model.middle_card_le_twentyfour` in `ThirtysevenExact.lean`, we have $33-h-b\le24$. The lemma applies to any selected set of middle vertices.
* If $b=2$, align the axis through the two banded points $A,B$ so that $AB$ has direction zero. By `Model.align_pair` the masks at $A,B$ are respectively $\{0,4,8,13,17,21\}$ and its opposite. At most 22 other points can have middle rows in this alignment. Indeed, given 23, `Pair35.realize` would produce at least 23 pairwise compatible states with a frame for every injective selection from them. Each pattern in `Pair35.all_excluded` is injective and admits no frame. Therefore none can occur, contradicting `Pair35.impossible`. These three lemmas impose no lower bound of 35 on the total size. Thus $31-h\le22$.

We are left with the following possibilities. The parameters in the third column are justified next.

| Interior banded points $b$ | Hull size $h$ | Cases per hull size | Middle points |
|---:|---:|---|---:|
| 0 | 9, 10 | one each | $33-h$ |
| 1 | 8 | $k=3,4,5$ | 24 |
| 1 | 9, 10 | $k=2,3,4,5$ each | $32-h$ |
| 2 | 9, 10 | one each | $31-h$ |

A banded hull vertex uses its ordinary arc row throughout. No hypothesis that all banded points are interior is made.

## 2. No banded interior point

Write the exterior turns, from one directed hull edge to the next, as $2+e_i$. Put $q=11-h$. The $e_i$ are positive and sum to $2q$. For each start $i$ let $m_i$ be the least number of consecutive terms, beginning at $i$, whose sum is at least $q$. The mean of the four-term sums is $8q/h<q$ and the mean of the five-term sums is $10q/h\ge q$. Thus some $m_i\ge5$ and some $m_i\le5$. Also $m_{i+1}\ge m_i-1$, by adjoining $e_i$ to the sum at $i+1$. Following the cyclic list from a high to a low value gives an index with $m_i=5$.

Rotate that edge to zero. After $j$ turns the direction is $2j$ plus the sum of the first $j$ excesses. At $h=10$ the excess first reaches 1 at step 5 and is below 2 up to step 9. The starts are exactly

$$
\{0,2,4,6,8,11,13,15,17,19\}.
$$

At $h=9$ the excess first reaches 2 at step 5. Let $a,c$ be the steps at which it first reaches 1 and 3 respectively. Then $1\le a\le5\le c\le9$. The starts for $0\le j\le8$ are

$$
2j+\mathbf{1}_{j\ge a}+\mathbf{1}_{j\ge5}+\mathbf{1}_{j\ge c}.
$$

This includes equality at a threshold, crossings on the same step, and $c=9$. The 25 choices give 21 sets up to integer rotation. The function `layouts` in `plain.py` enumerates them. Integer rotation transports every mask and all edge directions together, preserving the fractional comparisons. The local tests here impose no zero fractional part on a distinguished edge. The Boolean formula chooses a layout and sets exactly its arc rows.

## 3. One banded interior point

Let $A$ be that point and $P_i$ the counterclockwise hull vertices. Write $x_i$ for the direction of $AP_i$ and $s_i$ for that of $P_iP_{i+1}$. Take increasing lifts, adding 22 on each circuit. We may arrange

$$
x_i<x_{i+1}<s_i<x_i+11.
$$

Indeed $A$ is strictly inside, so each consecutive radial gap is in $(0,11)$ and the radii go around once. The edge vector is a positive combination of vectors in directions $x_{i+1}$ and $x_i+11$. At $P_i$ all outgoing rays lie in $[s_i,s_{i-1}+11]$, an interval of width less than 9 containing $x_i+11$ in its interior. Define

$$
\theta_i=s_i-x_i,\qquad \phi_i=11+x_i-s_{i-1}.
$$

The distances from $x_i+11$ to the two ends are $11-\theta_i$ and $11-\phi_i$. Thus both parameters lie in $(2,11)$. Reflection followed by reversal of the traversal interchanges them.

**Extra bound only for eight hull vertices.** Rotate so $x_i=0$. The directions from $P_i$ all lie strictly between 2 and 20, in an interval starting at $\theta_i$ of width less than 9. If $\theta_i\le3$ they fit bins 2 through 11. If $\theta_i\ge10$ they fit bins 10 through 19. The band condition at $A$, with axis $AP_i$, gives the six bins $0,4,8,13,17,21$. From both ends of this axis each third point lies on the same side of the line. Thus `Single35.Low.card_le` in `Sector22Low35.lean` gives at most 23 middle points other than the two ends in either case. Here we have 24. Reflecting gives the same bound on $\phi_i$. Hence for $h=8$ both parameters belong to $(3,10)$.

Choose the minimum of the $2h$ real parameters. Reflect and renumber as necessary to make it $\theta_0$. Put $B=P_0$, rotate $AB$ to zero, and set $k=\lfloor\theta_0\rfloor$. If the minimum were at least 6, then

$$
x_{i+1}-x_i=\theta_i+\phi_{i+1}-11\ge1.
$$

These gaps are angles at $A$ below 11. Bandedness would force every gap above 4, contradicting their sum of 22. This proves the listed ranges for $k$.

Write $r_i=\lfloor s_i\rfloor$ and $X_i=\lfloor x_i\rfloor$ modulo 22. The two offsets

$$
(r_i-X_i)\bmod22,\qquad (11+X_i-r_{i-1})\bmod22
$$

lie in $[k,11]$, or $[k,10]$ for $h=8$. The real differences lie in $[k,11)$ or $[k,10)$ respectively and differ from the integer differences by less than one. For $k\le3$ the checks also exclude hull labels $X_i=21$. If one occurred, $x_{h-1}\ge21$ in the circuit beginning at $x_0=0$. With $g_0=s_0+22-s_{h-1}>2$ the preceding turn, this gives $\theta_{h-1}=\theta_0+22-g_0-x_{h-1}<\theta_0$, impossible.

The directions from $B$ to $P_1,\ldots,P_{h-1}$ are ordered by convexity in the incident cone containing direction 11. The cone lies in $(2,20)$, so their bin labels are nondecreasing without wrap. The first is $k$ and the last is opposite $r_{h-1}$. The start of $B$ is $k$. Each occupied start has a successor at gap 2 through $24-2h$, since the other $h-1$ gaps each use at least two bins. In `eight.py` and `center.py` set a successor flag precisely for each actual successor. Both starts are occupied, all intervening starts are absent, and the joining edge has the first start's label. These assignments satisfy the order, endpoint and offset constraints. Only $A$ uses the band condition in this case.

## 4. Encoding a hypothetical example

For $b=2$ use the aligned interior points from Section 1 as $A,B$. All hull points remain among the other vertices. The verifier `twocenters.py` uses both band conditions and the two opposite six-bin masks. For $b=1$ use $A,B$ from Section 3, with the six-bin mask at $A$ and the arc starting at $k$ at $B$. In both cases a state $(i,x,y)$ records a row for one other point and its actual labels from $A,B$. Assign true precisely to occupied rows and chosen states, with the row of $B$ fixed separately when $b=1$.

**Triangle test.** Three cyclic directed edges of a triangle sum to zero as vectors. They cannot all lie in eleven consecutive half-open bins. Projection on the inward normal of that semicircle is nonnegative for every edge. For all projections to vanish, all three edges would have to be on its initial ray. Equivalently the three cyclic gaps between sorted labels must each be at most 11. A gap of at least 12 leaves a span of at most 10 between the other endpoints, and conversely.

Each state satisfies the same-side test $(x<11)\Leftrightarrow(y<11)$ by noncollinearity, has both reverse labels in its row, and passes the triangle test on $0,y,x+11$ modulo 22. Two occupied states use different rows. The actual direction joining them is compatible with both endpoint rows and both triangles with an anchor. For $b=0$ there are only rows, and each pair must admit a joining direction.

**Counting starts.** In the anchored models, consecutive bins cannot both be starts. Pair the bins as $(0,1),(2,3),\ldots,(20,21)$. At most $11-h$ pairs are empty. Every $12-h$ pairs thus contain a start. For $h=9$ we forbid all separated ten-subsets. They can be listed by subtracting the zero-based rank from each increasing label, giving a ten-subset of $0,\ldots,12$, with the original span at most 20 to ensure separation at the wrap. For $h=10$ we forbid both full parity classes, the only possible separated eleven-subsets. For $h=8$ the formula needs only the lower bound and successor conditions. Each requirement is necessary for a true configuration.

**Counting middle points.** With zero or one interior banded point, the checker reads the 28 colors of `Sector22PaletteColors.lean` and verifies that distinct middle rows of one color have no possible joining edge. Thus at most $28-(33-h-b)=h+b-5$ colors are absent. Set each absence variable according to the actual absence of its color, and each count flag according to whether its half of the color list contains at least that many absences. All subset implications and joint count limits then hold. With two interior banded points, `Sector22StarTable.lean` gives 25 colors on the available middle states. The verifier checks incompatibility within each color using both anchor triangles. At most $25-(31-h)=h-6$ colors can be absent. These color tests give necessary conditions even when the formula would permit additional assignments.

## 5. Verifying the local exclusions

Each JSON line describes a conjunction that the checker must rule out. In the anchored cases $(i,-1,-1)$ requests row $i$ alone, $(154+d,-2,-2)$ requires that start $d$ be absent, and an ordinary triple specifies a state. In the unanchored case each line gives rows, an optional edge to split, and rotations at which to use the exclusion. The proof uses only the selected vertices and the stated assumptions.

1. For each edge take the intersection of allowed forward and reversed labels. When a row alone is specified, allow all its feasible anchor labels. If two occupied starts have gap $g$ and the possible intermediate starts at offsets 2 through $g-2$ are absent, they are consecutive. The edge from the first vertex to the second must carry the first start. This applies automatically at gaps 2 and 3. Repeatedly remove any label unsupported in some triangle by the other two edge domains. An actual label survives every removal. An empty domain is a contradiction.
2. Let $f_{ij}=f_{ji}$ be the fractional part of the direction of edge $ij$. For forced outgoing bins at $i$ with forward gap 9 from $ij$ to $ik$, the strict angle bound gives $f_{ik}<f_{ij}$. At a banded vertex the same conclusion holds for gaps 1 and 5 by the open upper endpoints, and for 14 and 18 by the open lower endpoints at reverse gaps 8 and 4. If the bins coincide at $a$ and every remaining label of $jk$ has forward offset 1 through 10 from $a$, the cross product of $ij$ and $jk$ is positive. Since the vector $ik$ is their sum, $f_{ik}>f_{ij}$. A strict cycle is impossible. In anchored cases a strict descent below $f_{AB}=0$ is also impossible.
3. For circular bin distance $d$, the true angle differs from $d$ by less than one. Indeed distance to $22\mathbb Z$ is 1-Lipschitz and two fractions differ by less than one. Intersect the open interval $(d-1,d+1)$ with $(0,9)$. At a banded vertex, distances 0 or 1, 4 or 5, and 8 or 9 allow only $(0,1)$, $(4,5)$, and $(8,9)$ respectively. When a label is uncertain, use an interval enclosing all possibilities. If the upper endpoint for one angle in a triangle is at most the lower endpoint for another, the first angle is strictly smaller and its opposite side is strictly shorter. A strict cycle of length comparisons is impossible. This step uses Euclidean geometry.
4. An edge split must lead to contradictions for every surviving label. A sequence of proposed deletions in `twocenters.py` instead tests a single label under the current constraints, removes it only after refuting that choice, and repeats. A final contradiction is still required.

The negation of each verified conjunction is a valid clause. A common integer rotation of an unanchored contradiction is valid for the rotated rows. The counts below are per file before these rotations. The same local argument can appear in more than one case.

## 6. Boolean refutations and reproduction

The preceding sections construct a satisfying assignment from any hypothetical configuration, in at least one case. In each case the verifier reconstructs the clauses and checks the SHA-256 of the resulting DIMACS text against the proof header. For each added clause it assumes all its literals false. Each nonfinal referenced clause must then force a literal, and the final reference must give a contradiction. References can only use input clauses or previously checked steps. This is reverse unit propagation (RUP). Each of the 15 proofs ends with the empty clause, so none of the assignments exists. This proves the lower bound.

| File stem | Local checks | Variables | Input clauses | RUP steps |
|---|---:|---:|---:|---:|
| `centers-9` | 661 | 481 | 20,946 | 3,536 |
| `centers-10` | 1,231 | 481 | 61,767 | 14,285 |
| `eight-3` | 647 | 1,036 | 80,584 | 33,071 |
| `eight-4` | 297 | 1,133 | 108,499 | 49,053 |
| `eight-5` | 199 | 1,101 | 97,418 | 92,399 |
| `plain-9` | 8,148 | 228 | 33,406 | 208,796 |
| `plain-10` | 1,299 | 203 | 18,659 | 122,678 |
| `center-9-2` | 951 | 935 | 72,984 | 32,916 |
| `center-9-3` | 5,900 | 994 | 90,444 | 65,097 |
| `center-9-4` | 1,116 | 1,091 | 113,628 | 121,553 |
| `center-9-5` | 360 | 1,059 | 101,918 | 137,682 |
| `center-10-2` | 2,093 | 893 | 79,869 | 68,200 |
| `center-10-3` | 4,415 | 952 | 94,587 | 141,064 |
| `center-10-4` | 915 | 1,049 | 118,882 | 166,959 |
| `center-10-5` | 286 | 1,017 | 107,368 | 44,760 |
| **Total** | **28,518** | | **1,200,959** | **1,302,049** |

Use the unpacked package root and Python 3.9 or newer, with assertions enabled.

```sh
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work33/check_all.py
```

The first command checks the files. The second uses only the Python standard library. It rebuilds the 15 formulas from the three mask and color tables and the local certificates, then checks the compressed text proofs. It should print 15 lines beginning with `verified UNSAT` and finish with `All 15 finite contradictions verified.` The formula hashes and case totals are in `verification/record.json`. The expected output is in `verification/replay.log`. The discovery runs used CaDiCaL 2.1.2. Unused proof steps were removed. Verification does not call a solver.

The geometric reduction and its correspondence with the formulas require mathematical review. The packaged Lean files provide data for this computation. The earlier Lean package contains the proofs of the cited lemmas. The present reduction and the new certificate checks at 33 points have yet to be formalized in Lean. This calculation does not establish the general formula for arbitrary cardinalities.
