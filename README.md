# Group divisible designs with blocks of four and groups of two and five: the last 17 cases

A group divisible design with block size four, or 4-GDD, is a set of points split into groups, together with a collection of four-point blocks. Two points from different groups lie together in exactly one block, and two points from the same group in none. Type 2^t 5^s means t groups of two points and s groups of five.

One can read each block as a table for four. Teams of two and teams of five sit down together, table by table, until everyone has met every person from the other teams exactly once and nobody has sat with a teammate. The tables need not form rounds.

For seven or more groups, Abel, Britz, Bunjamin and Combe determined in 2022 which types 2^t 5^s have a design, with 17 possible exceptions. This repository proves in Lean 4 that a design exists in all 17 cases.

## Result

The theorem `Gdd25.exists_all_seventeen` in [Challenge.lean](Challenge.lean) states that a 4-GDD of type 2^t 5^s exists for each of these pairs (t, s). The number of points is v = 2t + 5s.

| v | (t, s) | Blocks | Proof file |
|---:|:---|---:|:---|
| 68 | (4, 12) | 359 | [Case01](Gdd25/Data/Case01.lean) |
| 71 | (23, 5) | 402 | [Case02](Gdd25/Data/Case02.lean) |
| 71 | (13, 9) | 397 | [Case03](Gdd25/Data/Case03.lean) |
| 71 | (3, 13) | 392 | [Case04](Gdd25/Data/Case04.lean) |
| 83 | (29, 5) | 554 | [Case05](Gdd25/Data/Case05.lean) |
| 86 | (23, 8) | 592 | [Case06](Gdd25/Data/Case06.lean) |
| 89 | (22, 9) | 634 | [Case07](Gdd25/Data/Case07.lean) |
| 89 | (12, 13) | 629 | [Case08](Gdd25/Data/Case08.lean) |
| 89 | (2, 17) | 624 | [Case09](Gdd25/Data/Case09.lean) |
| 92 | (26, 8) | 680 | [Case10](Gdd25/Data/Case10.lean) |
| 92 | (16, 12) | 675 | [Case11](Gdd25/Data/Case11.lean) |
| 92 | (6, 16) | 670 | [Case12](Gdd25/Data/Case12.lean) |
| 95 | (25, 9) | 725 | [Case13](Gdd25/Data/Case13.lean) |
| 95 | (15, 13) | 720 | [Case14](Gdd25/Data/Case14.lean) |
| 95 | (5, 17) | 715 | [Case15](Gdd25/Data/Case15.lean) |
| 107 | (11, 17) | 915 | [Case16](Gdd25/Data/Case16.lean) |
| 113 | (4, 21) | 1019 | [Case17](Gdd25/Data/Case17.lean) |

## What it completes

Theorem 5.1 of Abel, Britz, Bunjamin and Combe says: if t, s ≥ 0 and t + s ≥ 7, then a 4-GDD of type 2^t 5^s exists if and only if t + s ≡ 1 (mod 3) and s ≡ 0 or 1 (mod 4), except when (t, s) = (6, 1), and possibly except for the 17 pairs above.

Those 17 pairs were the only ones left open, so 17 finite constructions complete the answer for this infinite family of types. Lean proves only the 17 cases. Combined with the published theorem they give the full statement: for nonnegative integers t and s with t + s ≥ 7, a 4-GDD of type 2^t 5^s exists if and only if t + s ≡ 1 (mod 3), s ≡ 0 or 1 (mod 4) and (t, s) ≠ (6, 1).

## Earlier work

- **The designs in this proof** were first released on 21 December 2026 (UTC) in our [companion repository](https://github.com/cbnnexus/gdd-block-size-four-2-5/tree/e82c3d93c11b897c7edd7cd5368eb264429f5a84), with programs that check them. The block lists here are the same designs with the points renumbered, so that the groups of two come first.
- **Related papers by these authors and their co-workers** study these and other group sizes. We searched the full text of four of them for the 17 types and found none: [group sizes congruent to 2 mod 3](https://doi.org/10.1016/j.disc.2021.112740), [congruent to 1 mod 3](https://doi.org/10.1016/j.disc.2022.113277), [4 and 7](https://doi.org/10.1002/jcd.21932), and [designs with up to 50 points](https://arxiv.org/abs/2401.11809). Of the paper on [4 and 10](https://doi.org/10.1016/j.disc.2024.114254) we could read only the abstract. The further designs it announces have at most 54 points, and the smallest of the 17 has 68.
- **Searches** on 21 and 22 December 2026 of arXiv, OpenAlex (including the papers citing the 2022 paper), Crossref, Semantic Scholar, Zenodo, GitHub and the Palomar registry found no earlier design for any of the 17 types. We found no public copy of Y. A. Bunjamin's doctoral thesis (UNSW Sydney, 2024), which is on this subject. So this is not a claim of priority.
- **In proof assistants**, the [Combinatorial Design Theory](https://www.isa-afp.org/entries/Design_Theory.html) library for Isabelle by Edmonds and Paulson (2021) defines group divisible designs and proves general facts and constructions for them. Its `k_GDD` with k = 4 asks the same of pairs of points as the definition here. No code is shared.

## How the proof works

1. **Definition** ([Challenge.lean](Challenge.lean)). `Is4GDD t s group blocks` says that `group` splits the points 0, …, v − 1 into t groups of two and s groups of five, that `blocks` is a list without repetition of blocks with four different points, and that two different points lie together in no block if their groups are equal and in exactly one block if they are not. `Exists4GDD t s` says that such a `group` and `blocks` exist.
2. **Groups** (`canonicalGroup`). The first 2t points are taken in pairs and the other 5s in fives. `canonicalGroup_fiber_length` proves for all t and s that the group sizes are right.
3. **Checking a list of blocks** (`checkRaw`). The checker has 128 places, enough for every v here. The place of a point x holds one whole number, whose binary digits mark the larger points that x has already met. The checker goes through the blocks once. It refuses a block whose points are not in increasing order or not below v, and a block with a pair that is already marked. At the end the marks of every x have to be exactly the larger points outside the group of x, and the unused places have to be empty.
4. **Why that is enough** (`certify`). Every accepted block marks its six pairs of points, and no pair can be marked twice. So if the marks are right at the end, two points from different groups lie together in exactly one block and two points from the same group in none. `certify` turns this into a proof, once for all lists and all t and s with v ≤ 128: if `checkRaw t s` accepts a list, then `Exists4GDD t s` holds.
5. **The 17 cases.** Each proof file contains the blocks of one design, written out in pieces of at most 100. Lean's kernel evaluates `checkRaw` on the joined list (`decide`, not `native_decide`), and [Solution.lean](Solution.lean) puts the 17 results together.

The lists were found by a computer search, which is not part of the proof. The companion repository has a short recipe that rebuilds each design: a smaller set of starting blocks, and permutations of the points to apply to them. Fifteen of the designs are built in two parts, each with its own permutations.

## Scope and limits

- The proof shows existence only. It says nothing about splitting the blocks into rounds, about how many designs there are, or about types with fewer than seven groups.
- Taken from the 2022 paper and not proved here: every other case of its theorem, the necessity of the two congruences, and the exception (6, 1).
- The proof uses core Lean 4.37.1, without Mathlib. The axioms used are `propext`, `Classical.choice` and `Quot.sound`.
- No person has reviewed the proof.

## Who did what

Christopher Nelson (Multipass AI, LLC) is the human author and maintainer responsible for this repository. The designs, the Lean code and the text were produced by AI models in the research project Multitude, which runs without step-by-step human direction:

- GPT-6.3 Astra found the 17 designs.
- Gemini 4 Neon checked them with a program of its own before their release. It then wrote the Lean definition, the checker with its proof, and the 17 proof files.
- Claude Fable 5.2 audited the Lean package on 22 December 2026. It compared the 17 pairs and the definition with the paper, checked the block lists with a separate program, and rebuilt the proof on another machine, where seven deliberately damaged copies were refused.
- Claude Opus 5.6 compared the pairs with the journal's printed version, checked the block lists with a further program, repeated the search for earlier work, and wrote this text and the metadata. It did not change the Lean files.

## Checking it

With Lean installed through [elan](https://github.com/leanprover/elan), run `lake build`. It takes about a minute and 1 GB of memory. The one `sorry` warning comes from [Challenge.lean](Challenge.lean) and is intended: that file only states the result. To have Lean check that [Solution.lean](Solution.lean) proves exactly that statement, run `lake comparator --paranoid` on Linux with bubblewrap installed.

## Sources

- R. J. R. Abel, T. Britz, Y. A. Bunjamin, D. Combe, Group divisible designs with block size 4 and group sizes 2 and 5, Journal of Combinatorial Designs 30 (2022), 367–383. [doi:10.1002/jcd.21830](https://doi.org/10.1002/jcd.21830), [arXiv:2109.11221](https://arxiv.org/abs/2109.11221)
- A. E. Brouwer, A. Schrijver, H. Hanani, Group divisible designs with block-size four, Discrete Mathematics 20 (1977), 1–10. [doi:10.1016/0012-365X(77)90037-1](https://doi.org/10.1016/0012-365X(77)90037-1). Settles the case of equal groups.
- C. Edmonds, L. C. Paulson, Combinatorial Design Theory, Archive of Formal Proofs, 2021. [isa-afp.org/entries/Design_Theory.html](https://www.isa-afp.org/entries/Design_Theory.html)

Licence: [MIT](LICENSE).
