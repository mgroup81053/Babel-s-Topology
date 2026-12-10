import Definitions

namespace Babel

  /-- Main theorem of `T₀/¬T₁/T₂/¬T₂.lean`. -/
  theorem not_T₂_of_not_T₁ {X : Type*} [TopologicalSpace X]
      (h₁ : ¬ T1 X) : ¬ T2 X :=
    fun h₂ => h₁ (@T2Space.t1Space X _ h₂)

end Babel
