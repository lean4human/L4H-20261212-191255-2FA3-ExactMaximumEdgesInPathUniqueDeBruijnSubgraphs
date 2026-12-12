import Mathlib

def wishpool_target_prop : Prop :=
  ∃ value : ℕ → ℕ → ℕ,
    ∀ (q d : ℕ), 0 < q → 0 < d →
      let Vertex := Fin d → Fin q
      let EdgeWord := Fin (d + 1) → Fin q
      let source : EdgeWord → Vertex := fun e i => e i.castSucc
      let target : EdgeWord → Vertex := fun e i => e i.succ
      let isWalk (edges : Finset EdgeWord) (k : ℕ)
          (walk : Fin (k + 1) → Vertex) : Prop :=
        ∀ step : Fin k, ∃ e ∈ edges,
          source e = walk step.castSucc ∧ target e = walk step.succ
      let pathUnique (edges : Finset EdgeWord) : Prop :=
        ∀ (k : ℕ), 0 < k → ∀ (u v : Fin (k + 1) → Vertex),
          isWalk edges k u → isWalk edges k v →
          u 0 = v 0 → u (Fin.last k) = v (Fin.last k) → u = v
      (∃ edges : Finset EdgeWord, pathUnique edges ∧ edges.card = value q d) ∧
        ∀ edges : Finset EdgeWord, pathUnique edges → edges.card ≤ value q d
