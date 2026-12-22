module

/-!
# Existence of the 17 remaining 4-GDDs of type 2^t 5^s

An index-one group divisible design with block size `4` and group type `2^t 5^s`
(`4-GDD` of type `2^t 5^s`) consists of:
- a point set of cardinality `v = 2 * t + 5 * s`, represented as `Fin (2 * t + 5 * s)`;
- a partition of the point set into `t` groups of size `2` and `s` groups of size `5`,
  represented by a map `group : Fin (2 * t + 5 * s) → Fin (t + s)` whose first `t`
  fibers each have cardinality `2` and whose remaining `s` fibers each have
  cardinality `5`;
- a duplicate-free list `blocks` of 4-element subsets (represented as duplicate-free
  lists of length `4`) such that every pair of distinct points from the same group lies
  in `0` blocks and every pair of distinct points from different groups lies in
  exactly `1` block.

Theorem 5.1 of R. J. R. Abel, T. Britz, Y. A. Bunjamin, and D. Combe,
*Group divisible designs with block size 4 and group sizes 2 and 5*,
Journal of Combinatorial Designs 30(6) (2022), 367–383 (`doi:10.1002/jcd.21830`,
`arXiv:2109.11221v2`, Section 5), proves that for `t, s ≥ 0` with `t + s ≥ 7`,
a `4-GDD` of type `2^t 5^s` exists iff `t + s ≡ 1 (mod 3)` and `s ≡ 0` or `1 (mod 4)`,
except for the definite exclusion `(t, s) = (6, 1)` and 17 possible exceptions.
The theorem `exists_all_seventeen` below establishes existence for all 17 of those
remaining parameter pairs `(t, s)`. The rest of the infinite spectrum and the
`(6, 1)` exclusion rely on the published theorem and are not formalized here.
-/

@[expose] public section

namespace Gdd25

/-- `Is4GDD t s group blocks` asserts that `(group, blocks)` is an index-one
    group divisible design with block size `4` and group type `2^t 5^s` on
    `Fin (2 * t + 5 * s)`. -/
def Is4GDD (t s : Nat)
    (group : Fin (2 * t + 5 * s) → Fin (t + s))
    (blocks : List (List (Fin (2 * t + 5 * s)))) : Prop :=
  (∀ g : Fin (t + s),
    ((List.finRange (2 * t + 5 * s)).filter (fun x => group x == g)).length =
      if g.val < t then 2 else 5) ∧
  blocks.Nodup ∧
  (∀ b ∈ blocks, b.length = 4 ∧ b.Nodup) ∧
  (∀ x y : Fin (2 * t + 5 * s), x ≠ y →
    (blocks.filter (fun b => decide (x ∈ b) && decide (y ∈ b))).length =
      if group x = group y then 0 else 1)

/-- Existence of an index-one `4-GDD` of type `2^t 5^s`. -/
def Exists4GDD (t s : Nat) : Prop :=
  ∃ (group : Fin (2 * t + 5 * s) → Fin (t + s))
    (blocks : List (List (Fin (2 * t + 5 * s)))),
    Is4GDD t s group blocks

/-- Every one of the 17 possible exceptions `(t, s)` listed in Abel et al. (2022),
    Theorem 5.1 admits an index-one `4-GDD` of type `2^t 5^s`. -/
theorem exists_all_seventeen :
    Exists4GDD 4 12 ∧
    Exists4GDD 23 5 ∧ Exists4GDD 13 9 ∧ Exists4GDD 3 13 ∧
    Exists4GDD 29 5 ∧
    Exists4GDD 23 8 ∧
    Exists4GDD 22 9 ∧ Exists4GDD 12 13 ∧ Exists4GDD 2 17 ∧
    Exists4GDD 26 8 ∧ Exists4GDD 16 12 ∧ Exists4GDD 6 16 ∧
    Exists4GDD 25 9 ∧ Exists4GDD 15 13 ∧ Exists4GDD 5 17 ∧
    Exists4GDD 11 17 ∧
    Exists4GDD 4 21 := by
  sorry

end Gdd25
