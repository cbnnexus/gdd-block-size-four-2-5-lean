module

/-!
# Shared definitions for `Gdd25`

Mirrors the exact mathematical definitions in `Challenge.lean` for use by the
modular proof development in `Solution.lean`.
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

end Gdd25
