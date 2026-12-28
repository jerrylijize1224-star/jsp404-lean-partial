# Excluding two banded vertices at 34 points

**Claim.** In a set of 34 distinct Euclidean plane points with all angles strictly below $9\pi/11$, at most one vertex can be banded. Measure angles in units of $\pi/11$. A vertex is banded if all angles there lie in $[0,1)\cup(4,5)\cup(8,9)$.

This is a computer-assisted partial result. The new argument uses side lengths of Euclidean triangles. It has not been formalized in Lean and makes no assertion for abstract direction models without lengths. The single-banded and zero-banded cases are outside this proof. The value sought is from Bl. Sendov, [*Minimax of the angles in a plane configuration of points*](https://doi.org/10.1007/BF01874605), Acta Math. Hungar. 69 (1995), Theorem 4.1, p. 42. The project previously consulted the English and Russian sources. No further priority search was conducted.

## 1. The geometric reduction

Use the previously checked lemmas in the [35-point source package](https://github.com/jerrylijize1224-star/jsp404-lean-partial/blob/25e181c7f793caa03e9f647b7520d152d99583f9/jsp404-thirtyfive-exact-20261226.tar.xz). The following applications respect the cardinality conditions. In particular, the theorem excluding two banded vertices at 35 points cannot itself be applied at 34.

Suppose there are two banded vertices $A,B$. Three collinear points would have an angle of 11. Rotate so $AB$ has direction zero, and use half-open bins $[d,d+1)$ modulo 22. Reversal adds 11 and preserves the fractional part. By `Model.align_pair` the available bins at $A$ are $0,4,8,13,17,21$ and those at $B$ are their opposites. Rays from $A$ and $B$ towards the same third point lie on the same side of the axis. There is no third banded vertex, since three angles in the specified bands cannot sum to 11.

The classification in `Sector22Families` now gives an arc or a middle row at each other point. A star would be banded by `Model.star_band`. At most ten vertices fit arcs by `Model.arc_card`. Thus at least 22 of the other points do not fit arcs and must admit middle rows.

There cannot be 23 middle vertices distinct from $A,B$. Given such a set, `Pair35.realize` produces at least 23 compatible states, with a frame realizing every injective selection from them. Each pattern in `Pair35.all_excluded` is injective and has no such frame. Consequently none is contained in the set, contradicting `Pair35.impossible`. These three lemmas need no lower bound of 35 on the ambient cardinality. This leaves exactly 22 middle vertices and ten arc vertices besides $A,B$. In particular neither anchor can fit an arc.

Choose one admissible middle row per middle point. For each arc take the start of its occupied bins, as in `Hull.start_of_arc`. The ten starts are pairwise separated by at least two bins by `Hull.gap`. From one start $s$ to the next, the connecting edge has bin $s$ by `Hull.next_cut`. Gaps of two or three certify succession locally. For a gap of four, it suffices to know that the midpoint start is absent.

## 2. Necessary discrete conditions

Rows 0 through 153 are the 22 rotations of each of seven middle masks. Rows 154 through 175 are the ten-bin arc masks named by their starts. Each mask is disjoint from its opposite, so a row cannot be used twice. A state $(i,x,y)$ chooses one row and the actual bins from $A,B$ to its point.

* The three cyclic directed edges of a triangle cannot all lie in eleven consecutive bins. Their vectors sum to zero, whereas vectors in that half-open semicircle have nonnegative projection on its inward normal. Equality for all three would put all of them on the same initial ray. Equivalently all three cyclic gaps between the sorted labels are at most eleven.
* Check the reverse rays, the axis side and the triangle with $AB$. This gives 280 states in total. Two coexisting states must allow a common edge direction compatible with both endpoint masks and both anchor triangles.
* The checker reads a 25-color assignment for the middle states and directly verifies incompatibility within each color. At most three colors can be missing. The Boolean formula requires each four colors to include an occupied color.
* Of the eleven pairs of consecutive bins $(0,1),(2,3),\ldots,(20,21)$, at most one can be empty of starts. No consecutive bins can both be starts. Neither parity class can be fully occupied. The verification uses these conditions directly, independently of the 121 layouts used during discovery.

## 3. Local contradictions

Each line of `compact.jsonl` is a forbidden conjunction, possibly with an edge to split. An entry $(i,-1,-1)$ specifies only row $i$. An entry $(154+d,-2,-2)$ requires the absence of start $d$. Other entries specify actual states. Only the two anchors and the indicated vertices enter a local test.

Initialize possible directed edges with their allowed bins, impose reversal and forced successor edges, then repeatedly remove any label having no support in a triangle. Actual directions survive every removal. If no label remains on an edge the conjunction is impossible.

Write $f_{ij}$ for the fractional part of direction $ij$, equal to $f_{ji}$. With forced bins at a common source, a forward bin gap of 9 forces the second fraction below the first. At a banded source the same implication holds at gaps 1, 5, 14 and 18 by the band endpoints, using the reverse angle for 14 and 18. For two edges $ij,ik$ in bin $a$, if all surviving labels of $jk$ have forward offset 1 through 10 from $a$, then the cross product of $ij$ and $jk$ is positive. Since $ik=ij+jk$, this forces $f_{ik}>f_{ij}$. A strict cycle, or any fraction strictly below $f_{AB}=0$, is impossible.

There is a second, separate strict order on edge lengths. If two outgoing labels have circular bin distance $d$, their true angle differs from $d$ by strictly less than one. This follows from the distance-to-$22\mathbb Z$ function being 1-Lipschitz and the two fractions differing by less than one. All triangle angles lie in $(0,9)$. At a banded source distances 0 or 1, 4 or 5, and 8 or 9 give respectively the ranges $(0,1),(4,5),(8,9)$. For uncertain labels the checker uses the encompassing interval. If one upper endpoint is at most another lower endpoint in the same triangle, the first angle is strictly smaller. Its opposite side is strictly shorter. A cycle of such comparisons is impossible. This step uses only Euclidean side-angle order and integer endpoints.

For a split the checker fixes the specified edge in each surviving bin separately, imposes the reverse bin, and repeats the local tests. Every branch must fail. The 355 checks comprise 82 empty triangle projections, 136 fractional cycles, two descents below zero, 121 length cycles and 14 exhaustive edge splits.

## 4. Reproduction and scope

Run from the package root with Python 3.9 or newer, assertions enabled.

```sh
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work34/replay.py
```

The verifier reconstructs the geometric checks and a different Boolean encoding from the one used to find the cuts. It uses 481 variables and 20,485 clauses. It checks the formula digest and all 3,667 reverse unit propagation steps through the empty clause. The solver is unnecessary for verification. To regenerate the trace, point the CADICAL environment variable at CaDiCaL 2.1.2 and pass `--write`. The two Lean source files here supply data. Their proofs and all earlier geometric lemmas are in the linked 35-point source package. This calculation alone does not determine the sharp angle for 34 points.
