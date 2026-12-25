# A computer-assisted argument for the sharp angle at 35 points

The candidate value is

$$
\alpha(35)=9\pi/11=(1620/11)^\circ.
$$

This value is already in Bl. Sendov, [*Minimax of the angles in a plane configuration of points*](https://doi.org/10.1007/BF01874605), Acta Math. Hungar. 69 (1995), Theorem 4.1, p. 42. The project previously consulted the English and Russian papers. The contribution here is a finite argument and verification work for this case. We made no new priority search.

**Scope.** This is a mathematical argument with reproducible finite computations. It uses the [Lean reduction for 35 points](https://github.com/jerrylijize1224-star/jsp404-lean-partial/commit/7b7dda455a149fca157e241e36c047b4dc2d0224). The conversion from a configuration to a satisfying assignment of the final formulas is explained below. That conversion still needs a complete Lean proof. In particular this note does not report a completed Lean theorem for the 35-point value or for all cardinalities.

## 1. The configuration to exclude

Suppose 35 distinct points have every angle strictly less than 9, using $\pi/11$ as the unit. There cannot be three collinear points. Label each ray by the floor of its direction modulo 22. The 22 sectors are half-open. Opposite rays have labels differing by 11 and share their fractional part.

Here are the results from the Lean reduction that we use. All module names below are in `Prize/JSP404/`.

* By `Sector22Pair35.lean`, there is a unique banded point $A$. At $A$ every angle between distinct rays is in $(0,1)$, $(4,5)$ or $(8,9)$. There are exactly ten single-arc points and 24 middle points. The three sets are disjoint. A middle point admits one of the 154 rotated middle rows in `Sector22Finite.lean`. A row is a mask of allowed outgoing sectors.
* The single-arc points are precisely the vertices of the convex hull. Indeed, `Model.arc_iff_window` puts all rays there in a cone of width strictly below 9, so a line separates the vertex from the other points. Conversely the interior angle at a hull vertex is less than 9 and contains every outgoing ray. In particular $A$ is strictly inside the hull.
* With the ray from $A$ to any hull vertex $B$ at zero, the first occupied sector at $B$ is between 3 and 9. Every ray at $B$ makes an angle strictly below 8 with $BA$. These are `Model.anchor_of_thirtyfive` and `Model.arc_angle_lt_eight` in `Sector22Anchor35.lean`. The last inequality includes the boundary check for directions exactly at sector 3. The explicit plane model in `Sector22Positive.lean` uses the scaled complex arguments of the actual ray vectors.

Each rotation or reflection uses the actual directions before rounding. The angle condition at $A$ and the hull vertex set are intrinsic. Middle rows may be chosen afresh in the final coordinates.

## 2. Three possible values of the minimum

List the hull vertices $P_i$ counterclockwise, indexed cyclically. Lift directions $x_i$ of $AP_i$ in increasing order, with $x_{i+10}=x_i+22$. Consecutive differences are below 11 since $A$ is interior. Let $s_i$ be the lifted direction of the hull edge from $P_i$ to $P_{i+1}$ chosen so that

$$
x_{i+1}<s_i<x_i+11.
$$

The edge vector is the sum of the vectors from $A$ to $P_{i+1}$ and from $P_i$ to $A$, hence its direction is strictly between theirs. These inequalities give $-11<s_i-s_{i-1}<11$, so the difference is the positive exterior angle. Each such angle is greater than 2 and their sum is 22.

Put $\theta_i=s_i-x_i$ and $\phi_i=11+x_i-s_{i-1}$. With $AP_i$ at zero, all rays at $P_i$ lie between $\theta_i$ and $22-\phi_i$, with both endpoints realized. The ray to $A$ at 11 is between them. Both parameters are greater than 3 by the strict bound of 8. They are both less than 10 by the bound on the first sector, applied also after reflecting the plane and reversing the traversal order. That operation interchanges the two parameters.

Choose the minimum among the twenty real parameters. Reflect and relabel if necessary so that the minimum is $\theta_0$. Set $B=P_0$, take $x_0=0$, and let $k=\lfloor\theta_0\rfloor$. If $k\ge 6$, every difference $x_{i+1}-x_i=\theta_i+\phi_{i+1}-11$ is at least 1. The angle bands at $A$ then force every difference to exceed 4, contrary to their sum 22. The three remaining cases are $k=3,4,5$.

Write $r_i=\lfloor s_i\rfloor$ and $X_i=\lfloor x_i\rfloor$. Since the difference of two floors differs from the true difference by less than 1, we have

$$
k\le r_i-X_i\le 10,\qquad k\le 11+X_i-r_{i-1}\le 10.
$$

The inequalities use the previous turn when $i=0$. They can be checked by taking residues modulo 22. The ten starts $r_i$ are at least two sectors apart. Once $r_0=k$ has been fixed, the ten cyclic gaps have just two units of excess above 2. Distributing the two units with repetition gives exactly 55 possible layouts. The outgoing labels at $P_i$ belong to $r_i,\ldots,r_i+9$ modulo 22. From $B$ the directions to $P_1,\ldots,P_9$ lie in $[s_0,s_9-11]$ in increasing order by convexity. This interval has width less than 9 and does not wrap, so their integer labels are nondecreasing.

## 3. Encoding the remaining points

The independent checker reads four Lean source tables. The seven middle masks and their rotations give row labels 0 through 153. Labels $154+r$ represent arc starts $r$. Exclude $B$ itself, whose row is $154+k$. For each other point $P$ except $A$, select a row $i$ and a state $(i,x,y)$ where $x$ and $y$ label $AP$ and $BP$. Let $\bar d=(d+11)\bmod 22$.

1. At $A$ the six possible labels are $0,4,8,13,17,21$, by the angle bands and the zero direction $AB$. At $B$ the labels are $k$ through $k+9$. The two labels are on the same side of 11 because $P$ lies strictly on one side of the oriented line $AB$. Row $i$ contains $\bar x,\bar y$.
2. The labels of three cyclic edge vectors cannot all fit in any eleven consecutive sectors. Otherwise the vectors would all lie in a half-open semicircle and their sum could not vanish. Write $T(a,b,c)$ for passing this test. Require $T(0,y,\bar x)$.
3. For two selected states $(i,x,y),(j,u,v)$ the edge from the first point to the second needs a direction $d$ in row $i$ with $\bar d$ in row $j$ and both $T(x,d,\bar u)$ and $T(y,d,\bar v)$. For consecutive hull vertices the direction is the earlier start. In the first two cases the checker imposes the nondecreasing order and the required edge label also between successive non-anchor hull points. Omitting those clauses in the last case only relaxes the test.
4. The 28 colors in `Sector22PaletteColors.lean` give at most one middle point per color. The checker tests every pair within each color, including a row with itself, for impossibility of opposite directions. Thus the 24 middle points have distinct rows and colors. At most four colors can be absent. The checker splits colors into two sets of fourteen. It forbids five missing colors in either half and uses auxiliary variables for at least one through four missing in each half to forbid a combined five.
5. Exclude rotations and reflections of the forbidden middle-row lists in `Sector22CoreCatalog.lean` and, for $k=3,4$, `Sector22CoreCatalog37.lean`. These are the 20 and 96 local exclusions established by `Cores38.excluded` and `Cores37.excluded`. The transport arguments are used in `ThirtysevenExact.lean`. They apply to any selection containing the listed rows, independently of the total number of selected middle rows.

Use Boolean variables for the chosen layout, rows, states, missing colors and their counts. Set each according to a hypothetical configuration. Include one layout, its nine non-anchor arc rows, the two bounds from Section 2, and one allowed state for each selected row. Incompatible selections give negative clauses. The checker can omit uniqueness constraints because this particular assignment already chooses one state per selected row and one layout.

## 4. Checking forbidden local selections

A local selection may fix a state, require only its row, or specify the layout. The last type of condition is retained explicitly in the clause. A row-only entry allows the two incoming labels to vary independently over their possible values. Enlarging a domain this way preserves every real configuration.

For each edge keep a set of possible sectors and maintain the antipodal set on its reverse. In addition to explicit layout adjacencies, starts at positive distance 2 or 3 must be consecutive, since there is no room for another start between them. Repeatedly delete an edge label when the other two edges in some triangle admit no choices passing $T$. The real labels would remain throughout.

When a domain becomes a singleton, its fractional part is still unknown. Two rules compare these parts. A reversed edge has the same fraction.

* For two rays at one point with sector difference 9, the second fraction must be smaller. Otherwise the true gap is in $[9,10)$, which is forbidden. At $A$ the same strict decrease holds at differences $1,5,14,18$ by the three angle bands. For the last two differences, take the complementary angle in a full turn of 22.
* Suppose $ij$ and $ih$ have the same label $a$ and every possible label $d$ of $jh$ satisfies $1\le(d-a)\bmod 22\le10$. The direction from $ij$ to $jh$ then lies strictly between 0 and 11. The determinant of $ij$ with $ih=ij+jh$ is positive. Within their common sector the fraction on $ih$ must exceed that on $ij$.

An empty domain, a cycle of strict decreases, or a decrease from the zero fraction on $AB$ proves the local selection impossible. The checker recomputes every such exclusion before adding its negative clause.

## 5. Finite conclusion and upper bound

The independent replay reconstructs the three formulas, checks the local exclusions, and verifies a reverse unit propagation trace for each. It negates the proposed derived clause, follows unit implications in previously validated clauses, and demands a contradiction. Each trace ends with the empty clause. The three formulas therefore admit no assignment of the kind described above.

| $k$ | Local exclusions | Variables | Input clauses | Checked steps |
|---|---:|---:|---:|---:|
| 3 | 3,525 | 936 | 91,664 | 59,733 |
| 4 | 643 | 1,033 | 117,017 | 59,612 |
| 5 | 0 | 1,001 | 93,106 | 22,690 |

The three cases exhaust the putative counterexample. This gives the lower bound in the computer-assisted argument. For every larger threshold, the verified sharpness result for 36 points in `ThirtysixExact.lean` provides a 36-point set with all angles below that threshold. Deleting one point preserves those strict inequalities and gives the matching upper bound for 35 points.

## Reproduction

From the extracted package root, run the following commands with Python 3.9 or later and its standard library. Keep assertions enabled.

```sh
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work35/independent/recheck.py
```

The three stored traces are sufficient. No SAT solver is required for this replay. The Lean audit and the exact list of formalized results are described in the package README.
