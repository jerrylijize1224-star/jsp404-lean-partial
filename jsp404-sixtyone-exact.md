# The sharp angle for 61 through 64 points

Lean proves that every 61 distinct points of the Euclidean plane determine an angle of at least $5\pi/6=150^\circ$. For each larger threshold there is a counterexample of size 64, from which one may take subsets. In particular

$$
\alpha(61)=\alpha(62)=\alpha(63)=\alpha(64)=5\pi/6.
$$

The values are in Bl. Sendov, [*Minimax of the angles in a plane configuration of points*](https://doi.org/10.1007/BF01874605), Acta Math. Hungar. 69 (1995), Theorem 4.1, p. 42. The project previously checked the English and Russian papers. The contribution here is a finite argument for the 61-point lower bound and its Lean formalization. The project already had 63 and 64 from its general theorems about powers of two and their predecessors. No new literature or priority search was made. The general classification is still open in this development.

## Counting within a fixed grid

Suppose all angles are strictly below 150 degrees. Measure directions in units of $\pi/12$ and assign each directed edge a bin $[d,d+1)$ modulo 24. Reversing the edge adds 12 to its bin and preserves its fractional part. The circular distance of two outgoing bins is at most ten. A **mask** at a point is a set of bins containing every outgoing direction there.

The cover in `Sector24Finite.lean` uses rotations of fourteen masks. In order, it has one arc pattern, ten middle patterns and the following three seven-bin patterns.

| Pattern | Bin offsets |
|---|---|
| A | 0, 4, 8, 9, 10, 14, 18 |
| B | 0, 4, 5, 9, 10, 14, 19 |
| C | 0, 1, 5, 9, 10, 15, 19 |

1. At most eleven vertices fit an arc. Their outgoing rays lie in eleven consecutive bins. The smallest and largest real directions in this interval are less than ten units apart by the angle bound. Therefore the initial directions of any two such cones are more than two units apart modulo 24, since the joining edge must have opposite directions in them. Twelve such initial directions would require more than 24 units.
2. At most forty vertices fit middle patterns. The verifier checks a list of 80 supersets, none containing opposite bins. Each middle mask is assigned two distinct supersets containing it. Distinct points cannot share a superset, because of the two orientations of their joining edge.
3. Call the vertices fitting neither of the preceding families special. For 61 or more points, at least ten vertices are special in **every** rotated grid. The set may change after rotation. Each special point fits some rotation of A, B or C.

Two rows are compatible if they allow the joining edge in opposite directions. Choose one row per special point. The chosen rows are distinct and pairwise compatible. A six-coloring rules out more than six vertices using only B and C. We may therefore select a special point with a row of type A.

## Changing the angular origin

At the selected point measure directions from the start of its A mask. Bins 0, 4, 14 and 18 are all occupied. Omitting any one of them would give a middle mask. Let $x_j$ be any ray in occupied bin $j$ and fix $x_4$ once. Differences of lifted directions cannot lie in $[10,14]$. In particular

$$
x_{14}-x_4<10,\quad x_{18}-x_4>14,\quad x_{14}-x_0>14.
$$

Change the origin so this chosen $x_4$ is at 5, adding $5-x_4$ to each direction. Each ray originally in bin 0 ends in bin 0 by the first and third inequalities. Rays in bin 4 end in 4 or 5. Rays in 8 end in 9 since $x_{18}-x_8<10$. Rays in 9 end in 9 or 10. Rays in 10 end in 10 since $x_{10}-x_0<10$. The 14 and 18 bins become 14 and 19. Thus the chosen point fits B at start zero. This step is proved by `Model.rotate_first` in `Sector24Rotate.lean`.

## The forced cycle

Number the rotations of A by 0 through 23 and those of B and C by 24 through 47 and 48 through 71. The distinguished row is 24. The graph in `Sector24Graph.lean` has 45 neighbors at this row. A checked nine-coloring bounds any compatible subset there by nine.

For **62 points**, the same count gives at least eleven special points. Removing the distinguished point leaves at least ten, a contradiction already. For **61 points**, the distinguished point must itself be special, with exactly nine other special points. For each of the nine labels below, deleting that label from the neighborhood leaves an eight-colorable graph. Hence all nine labels are forced. Their order around the following list records a chain of comparisons, independent of the geometric order of the points.

$$
24,14,4,18,8,22,12,2,16,6,24.
$$

At each A vertex the rays to the preceding and following vertices have offsets 8 and 10. At B they have offsets 4 and 10. These facts follow by intersecting the two endpoint masks with reversal. A forward bin gap of ten forces a strict decrease of the fraction, since the true angle is below ten. At A the occupied offsets give the chain

$$
8\longrightarrow18\longrightarrow4\longrightarrow14\longrightarrow0\longrightarrow10.
$$

Each arrow advances ten bins modulo 24. At B offsets 0 and 14 are both present, since otherwise there is a covering middle row. Use the last three arrows. Thus at every vertex the edge to the next vertex has smaller fractional part than the edge to the preceding vertex. Reversing directions preserves fractions. This strict cycle is impossible. See `Circuit.impossible` in `Sector24Cycle.lean`.

## Sharpness and checking

The lower bound now holds for every size at least 61. The earlier six-level binary construction supplies the matching upper bound through 64 for every strictly larger threshold. The theorem `sixtyone_sixtyfour_isSharpBound` in `SixtyoneExact.lean` combines these on ordinary point sets. The file also proves `alpha_sixtyone` and `alpha_sixtytwo`.

The package pins Lean and mathlib, includes all 15 local source modules in the dependency closure and includes the generator of the finite tables. The generator is optional. The kernel checks the cover, the tables, the colorings and the implication for the original extremal quantity. From the unpacked package directory run the following commands.

```sh
shasum -a 256 -c MANIFEST.sha256
lake exe cache get
lake build
lake env lean Prize/Audit.lean
```
