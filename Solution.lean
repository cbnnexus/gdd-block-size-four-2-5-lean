module

public import Gdd25.Defs
import Gdd25.Data.Case01
import Gdd25.Data.Case02
import Gdd25.Data.Case03
import Gdd25.Data.Case04
import Gdd25.Data.Case05
import Gdd25.Data.Case06
import Gdd25.Data.Case07
import Gdd25.Data.Case08
import Gdd25.Data.Case09
import Gdd25.Data.Case10
import Gdd25.Data.Case11
import Gdd25.Data.Case12
import Gdd25.Data.Case13
import Gdd25.Data.Case14
import Gdd25.Data.Case15
import Gdd25.Data.Case16
import Gdd25.Data.Case17

/-!
# Proved solution: existence of all 17 remaining 4-GDDs of type 2^t 5^s

Combines the 17 independently certified designs into the single theorem
`Gdd25.exists_all_seventeen` matching `Challenge.lean`.
-/

@[expose] public section

namespace Gdd25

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
    Exists4GDD 4 21 :=
  ⟨exists_4_12,
   exists_23_5, exists_13_9, exists_3_13,
   exists_29_5,
   exists_23_8,
   exists_22_9, exists_12_13, exists_2_17,
   exists_26_8, exists_16_12, exists_6_16,
   exists_25_9, exists_15_13, exists_5_17,
   exists_11_17,
   exists_4_21⟩

end Gdd25
