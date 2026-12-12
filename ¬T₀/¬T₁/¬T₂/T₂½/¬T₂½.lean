import Definitions

namespace Babel

  /-- Main theorem of `¬T₀/¬T₁/¬T₂/T₂½/¬T₂½.lean`. -/
  theorem «not_T₂½_of_not_T₂» {X : Type*} [TopologicalSpace X]
      (h₂ : ¬ T2 X) : ¬ T25 X :=
    fun h₂₅ => h₂ (@T25Space.t2Space X _ h₂₅)

end Babel
