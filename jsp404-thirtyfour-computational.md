# A computer-assisted proof of the sharp angle at 34 points

**Result.** Every 34 distinct points in the Euclidean plane determine an angle at least $9\pi/11$. For every strictly larger threshold a 34-point counterexample exists. Thus

$$
\alpha(34)=9\pi/11=(1620/11)^\circ.
$$

The value appears in Bl. Sendov, [*Minimax of the angles in a plane configuration of points*](https://doi.org/10.1007/BF01874605), Acta Math. Hungar. 69 (1995), Theorem 4.1, p. 42. The project previously consulted the English and Russian versions. This argument supplies a finite reduction and checkable certificates. No additional literature or priority search was conducted. The new reduction and certificate checks for 34 points are outside Lean. This does not establish the formula for arbitrary cardinalities.

The upper bound follows from the [Lean proof at 35 points](https://github.com/jerrylijize1224-star/jsp404-lean-partial/blob/25e181c7f793caa03e9f647b7520d152d99583f9/ThirtyfiveExact.lean). For each threshold above the stated value take a 35-point configuration below that threshold and remove one point. The rest of this note proves the lower bound.

## Why these cases suffice

Measure angles in units of $\pi/11$. The following argument is for distinct points in the Euclidean plane. Suppose all three-point angles are strictly below 9. No three points are collinear. Assign each directed edge its half-open direction bin $[d,d+1)$ modulo 22, together with a fractional part. Rotating the whole configuration always preserves the angle hypothesis.

Use the project lemmas in the [verified 35-point source package](https://github.com/jerrylijize1224-star/jsp404-lean-partial/blob/25e181c7f793caa03e9f647b7520d152d99583f9/jsp404-thirtyfive-exact-20261226.tar.xz). The [two-banded argument](jsp404-thirtyfour-pair.md) excludes any such configuration with two banded vertices. This part uses a separate point-pair normalization before any normalization below.

An arc vertex is precisely a vertex of the convex hull. By `Model.arc_iff_window`, at an arc vertex all rays lie in a cone of angular width strictly less than 9, so the vertex is extreme. Conversely, the two hull edges at any extreme vertex enclose all rays there, and its interior angle is less than 9. In particular the set of arc vertices is independent of the orientation.

Take all arc vertices first. For each remaining vertex choose one of its admissible middle masks if possible. Otherwise `Model.classify` gives a star. Every star is banded by `Model.star_band`, so at most one vertex remains a star. There are at most 24 middle vertices by `Model.middle_card_le_twentyfour` in `ThirtysevenExact.lean`. This particular lemma has no lower bound on the number of points. These facts imply there are at least nine arc vertices. Each exterior turn on the hull is strictly greater than 2 and they sum to 22, so there are at most ten. After any rotation, make the choices again. Only the following partitions are possible.

| Hull vertices | Middle rows | Star rows | Check |
|---:|---:|---:|---|
| 10 | 24 | 0 | `ten` |
| 10 | 23 | 1 | `single` |
| 9 | 24 | 1 | `aligned-3`, `aligned-4`, `aligned-5` |

Here the number of stars counts only unassigned vertices after the arc and middle selections. A banded vertex may already have been assigned to another class.

## Choosing the direction bins

List the hull edges counterclockwise. Each outgoing edge is the initial ray at its hull vertex, and the bin of that edge is an occupied start. All outgoing bins there belong to the consecutive ten-bin mask starting at that bin. Consecutive starts are separated by at least two bins. If two starts have forward offset 2 or 3, there cannot be a start between them. The chord from the first vertex to the second is the outgoing edge of the first and has its start label.

### Ten hull vertices

Let $2+e_i$ be the turn from edge $i$ to edge $i+1$ in cyclic order. Then all $e_i>0$ and their sum is 2. Let $h_i$ be the least positive $j$ such that $e_i+\cdots+e_{i+j-1}\ge1$. The mean of the ten sums of five consecutive terms is 1, so some $h_i\le5$. The mean of the sums of four terms is $4/5$, so some $h_i\ge5$. Deleting the first positive term shows $h_{i+1}\ge h_i-1$. Thus some $h_i=5$, including the boundary case when a sum equals 1.

Rotate the corresponding edge to direction zero. For $j=0,\ldots,9$ the $j$-th edge after it has direction $2j+\sum_{k=0}^{j-1}e_{i+k}$. The extra sum is below 1 for $j<5$ and belongs to $[1,2)$ for $5\le j\le9$. The starts therefore form exactly
$$\{0,2,4,6,8,11,13,15,17,19\}.$$
A further rotation by 11 preserves this set. If a star occurs, this lets us choose its mask rotation in the range 0 through 10. The rotation just transports the chosen masks. The proof does not require a fixed edge with fractional part zero after transport.

### Nine hull vertices

In this case a star is compulsory in every coordinate system. Its vertex $A$ is banded and is independent of the coordinates because the band condition concerns real angles, and there cannot be two banded vertices. The other 24 non-hull vertices must all admit middle rows in every orientation.

For each hull vertex $P_i$ let $x_i$ be the direction of $AP_i$ and $s_i$ the direction of $P_iP_{i+1}$, increasing the parameter by 22 after each circuit. As $A$ is strictly inside the polygon, we may choose consistent lifts satisfying $x_i<x_{i+1}<s_i<x_i+11$. Indeed the directed chord is a positive combination of the ray in direction $x_{i+1}$ and the opposite of the ray in direction $x_i$. The angle between those two vectors is less than 11. The outgoing directions at $P_i$ fill a subset of $[s_i,s_{i-1}+11]$ containing the endpoints and the direction $x_i+11$. Define
$$
\theta_i=s_i-x_i,\qquad \phi_i=11+x_i-s_{i-1}.
$$
Reflection and reversal of the traversal exchange the two quantities. At each $P_i$ rotate to $x_i=0$. The ray $P_iA$ is now at 11, so all directions at $P_i$ lie strictly between 2 and 20, in an interval of width below 9 starting at $\theta_i$.

If $\theta_i\le3$, these rays fit bins 2 through 11. If $\theta_i\ge10$, they fit bins 10 through 19. Both are impossible by `Single35.Low.card_le` in `Sector22Low35.lean`. Its hypotheses are the alignment, the six bins at the banded point, the indicated ten-bin mask at the hull vertex, and in the high case the same-side property for third points. In this application the 24 other non-hull vertices all have middle masks. The lemma allows at most 23. Reflection gives the same conclusion for $\phi_i$. Thus both parameters lie strictly between 3 and 10. This uses the low-bin lemma itself, which has no hypothesis of 35 points.

Choose the minimum of all eighteen real parameters. Reflect and renumber if needed so it is $\theta_0$. Align $AP_0$ to zero, write $B=P_0$, and let $k=\lfloor\theta_0\rfloor$. If the minimum were at least 6, then
$$x_{i+1}-x_i=\theta_i+\phi_{i+1}-11\ge1.$$
These positive gaps are less than 11. They are angles at $A$, so each must be greater than 4. Their sum would exceed 22. This leaves $k=3,4,5$.

Put $r_i=\lfloor s_i\rfloor$ and $X_i=\lfloor x_i\rfloor$, reducing labels modulo 22. The starts are separated by at least two bins, so each consecutive gap is at most six, since the other eight gaps use at least sixteen bins. The two offsets
$$(r_i-X_i)\bmod22,\qquad (11+X_i-r_{i-1})\bmod22$$
lie in $[k,10]$ because the real differences lie in $[k,10)$ and differ from their integer counterparts by strictly less than one. When $k=3$, no hull vertex has $X_i=21$. Otherwise $x_8\ge21$ and, writing $g_0=s_0+22-s_8>2$, one gets $\theta_8=\theta_0+22-x_8-g_0<\theta_0$, contrary to minimality.

The directions from $B$ to $P_1,\ldots,P_8$ are ordered by convexity, all in the unwrapped interval between the two incident edges at $B$. Thus the bins $Y_i$ of $BP_i$ are nondecreasing, with $Y_1=k$ and $Y_8$ opposite $r_8$.

The checks `aligned-3`, `aligned-4`, `aligned-5` use these conditions. A state gives a row and its two bins from $A,B$. The row of $B$ is already fixed by $k$. Each other point must be on the same side of the axis as seen from either anchor. Two states must admit a joining direction compatible with both anchor triangles. A successor flag for two starts requires both starts and the absence of any intermediate start. The actual successors satisfy these flags and the endpoint, ordering and offset constraints above. Local exclusions can use only rows in place of states, in which case all admissible bins from each anchor are allowed. Only $A$ uses the band condition. The fractional part of $AB$ is zero.

## Independent finite verification

The local tests for directions, fractional order and Euclidean side lengths are given in the [two-banded argument](jsp404-thirtyfour-pair.md). In the ten-hull-vertex cases no edge is required to have fractional part zero. In the nine-hull-vertex cases the axis is fixed. In either setting only the chosen star, when present, uses the stronger angle bands.

The verifier reads the fixed masks in `Sector22Finite.lean`. Each of seven middle masks has 22 rotations, then there are 22 arc and 22 star masks. An occupied row has all its rays in the corresponding mask. No two vertices can use the same mask since no mask contains an antipodal pair. The program checks that two rows of the same middle color cannot both be occupied. It reads the 28-color partition from `Sector22PaletteColors.lean`.

In the ten-hull-vertex checks each local certificate records a selection of row indices, an optional edge to split and a list of integer rotations. The verifier checks the exclusion at the recorded orientation before applying those rotations. The comparisons use only circular offsets, the same-bin condition and the classification. All are invariant under integer rotation. The split edge is checked in every surviving bin. No test uses properties of an omitted point.

In the three aligned checks the verifier instead works directly with the rows and states in the chosen coordinates. It does not rotate these certificates. In all checks each Boolean row variable is true exactly for a chosen row. The formula forbids any pair with incompatible opposite directions and includes the verified local exclusions. In the nine-vertex case, at least nine of the eleven disjoint pairs of consecutive bins must contain a start. This follows from having nine starts with no adjacent pair. For the middle rows at most four or five colors can be absent, according as there are 24 or 23 of them. In either half of the 28 colors, any $k$ absent colors force a flag for that count, up to the allowed limit. A subset one larger is forbidden. A pair of flags whose counts sum to one more than the limit is forbidden. Setting the flags according to the true counts satisfies these constraints in any actual configuration.

For each formula the independent verifier binds the proof to the exact input by checking the SHA-256 digest. Each derived clause is checked by assuming its negation and following a list of previous clauses. All but the last must propagate a single literal. The last must give a contradiction. The proof must end in the empty clause. Search heuristics, numerical guesses and solver exit codes play no role in this replay.

## Results and reproduction

| Case | Local certificates | Boolean variables | Input clauses | Checked steps |
|---|---:|---:|---:|---:|
| Two banded vertices | 355 | 481 | 20,485 | 3,667 |
| Ten hull vertices, 24 middle rows | 618 | 200 | 11,224 | 61,247 |
| Ten hull vertices, 23 middle rows and a star | 3,173 | 213 | 23,698 | 194,058 |
| Nine hull vertices, minimum bin 3 | 660 | 992 | 79,144 | 48,240 |
| Nine hull vertices, minimum bin 4 | 280 | 1,089 | 106,742 | 89,056 |
| Nine hull vertices, minimum bin 5 | 130 | 1,057 | 95,638 | 146,117 |
| Total | 5,216 |  | 336,931 | 542,385 |

The local counts precede rotation. The two ten-vertex cases use 2,984 and 9,367 rotated clauses respectively. The aligned checks reuse a subset of local exclusions found during the 35-point work. Each is verified again under the present hypotheses. The six empty-clause derivations exhaust all cases above, contradicting the assumption that every angle is strictly below the bound.

Use the package root and Python 3.9 or newer, with assertions enabled. No network access or SAT solver is needed for verification.

```sh
shasum -a 256 -c MANIFEST.sha256
python3 -B research/work34/replay.py
python3 -B research/work34/outer.py
python3 -B research/work34/aligned.py
```

The first command checks the packaged files. The three Python commands reconstruct the six formulas from the tables and local certificates and check the supplied proofs, independently of the discovery programs. A successful run prints six lines beginning with `verified UNSAT`. The proof files are compressed text. For optional regeneration set CADICAL to the path of CaDiCaL 2.1.2 and add `--write` to the Python commands. The three Lean files in this calculation package supply data. The linked 35-point release contains the earlier Lean proofs. The reasoning from point configurations to the finite models is given here and in the accompanying pair argument.
