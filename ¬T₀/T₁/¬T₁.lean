import Definitions

namespace Babel

  /-- Main theorem of `¬T₀/T₁/¬T₁.lean`. -/
  theorem not_T₁_of_not_T₀ {X : Type*} [TopologicalSpace X]
      (h₀ : ¬ T0 X) : ¬ T1 X :=
    fun h₁ => h₀ (@T1Space.t0Space X _ h₁)

end Babel
