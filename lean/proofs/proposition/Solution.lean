import Target

private def Vortex.charge : Fin 2 → ℤ := ![1, -2]
private noncomputable def Vortex.x : Fin 2 → ℝ := ![4, -1]
private def Vortex.y : Fin 2 → ℝ := ![0, 0]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hcharges : ∀ j, Vortex.charge j ≠ 0 := by
    intro j
    fin_cases j <;> decide
  have hinj : Function.Injective (fun j => (Vortex.x j, Vortex.y j)) := by
    intro j k hjk
    have hx := congrArg Prod.fst hjk
    fin_cases j <;> fin_cases k <;> first | rfl | norm_num [Vortex.x] at hx
  have hh := h 2 (by decide) (1 / 10) (by norm_num) Vortex.charge Vortex.x Vortex.y hcharges hinj
  dsimp only at hh
  have erase_zero : (Finset.univ : Finset (Fin 2)).erase 0 = {1} := by decide
  have erase_one : (Finset.univ : Finset (Fin 2)).erase 1 = {0} := by decide
  specialize hh (by
    intro j
    fin_cases j
    · change ((-(Vortex.charge 0 : ℝ) * (1 / 10) * Vortex.y 0 - _) = 0) ∧ _
      norm_num [erase_zero, Vortex.charge, Vortex.x, Vortex.y]
    · change ((-(Vortex.charge 1 : ℝ) * (1 / 10) * Vortex.y 1 - _) = 0) ∧ _
      norm_num [erase_one, Vortex.charge, Vortex.x, Vortex.y])
  obtain ⟨k, hk, _⟩ := hh 0
  fin_cases k <;> norm_num [Vortex.x] at hk
