import Definitions

namespace Babel

  /-- Main theorem of `¬T₀/¬T₁/¬T₂/¬T₂½/¬Urysohn/¬T₃/¬T₃½/¬T₄/T₅/¬T₅.lean`. -/
  theorem not_T₅_of_not_T₄ {X : Type*} [TopologicalSpace X]
      (h₄ : ¬ T4 X) : ¬ T5 X :=
    fun h₅ => h₄ (@CompletelyNormalSpace.toNormalSpace X _ h₅)

end Babel
