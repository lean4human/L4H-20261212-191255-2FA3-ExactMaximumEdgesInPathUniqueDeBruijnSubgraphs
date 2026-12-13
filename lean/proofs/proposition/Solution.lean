import Target

private def admissibleEdges (q d : ℕ)
    (edges : Finset (Fin (d + 1) → Fin q)) : Prop :=
  let Vertex := Fin d → Fin q
  let EdgeWord := Fin (d + 1) → Fin q
  let source : EdgeWord → Vertex := fun e i => e i.castSucc
  let target : EdgeWord → Vertex := fun e i => e i.succ
  let isWalk (k : ℕ) (walk : Fin (k + 1) → Vertex) : Prop :=
    ∀ step : Fin k, ∃ e ∈ edges,
      source e = walk step.castSucc ∧ target e = walk step.succ
  ∀ (k : ℕ), 0 < k → ∀ (u v : Fin (k + 1) → Vertex),
    isWalk k u → isWalk k v →
    u 0 = v 0 → u (Fin.last k) = v (Fin.last k) → u = v

theorem wishpool_solution : wishpool_target_prop := by
  classical
  let value : ℕ → ℕ → ℕ := fun q d =>
    ((Finset.univ : Finset (Finset (Fin (d + 1) → Fin q))).filter
      (admissibleEdges q d)).sup Finset.card
  refine ⟨value, ?_⟩
  intro q d hq hd
  change (∃ edges, admissibleEdges q d edges ∧ edges.card = value q d) ∧
    ∀ edges, admissibleEdges q d edges → edges.card ≤ value q d
  let candidates : Finset (Finset (Fin (d + 1) → Fin q)) :=
    Finset.univ.filter (admissibleEdges q d)
  have empty_admissible : admissibleEdges q d ∅ := by
    intro k hk u v hu hv hfirst hlast
    obtain ⟨e, he, _, _⟩ := hu ⟨0, hk⟩
    simp at he
  have candidates_nonempty : candidates.Nonempty := by
    refine ⟨∅, ?_⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, empty_admissible⟩
  obtain ⟨edges, hedges, hcard⟩ :=
    Finset.exists_mem_eq_sup candidates candidates_nonempty Finset.card
  refine ⟨⟨edges, (Finset.mem_filter.mp hedges).2, ?_⟩, ?_⟩
  · exact hcard.symm
  · intro other hother
    exact Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hother⟩)
