import Mathlib

/-! Mazzuoccolo and Mkrtchyan, Expanding vertices to triangles in cubic graphs,
arXiv:2504.19201v1, Conjecture 8; https://arxiv.org/abs/2504.19201.
Edges have separate labels, so parallel edges are retained. Loops are excluded.
An expanded cubic vertex has three darts, joined pairwise to form a triangle.
A color denotes membership in one of four perfect matchings; every edge has
at least one color, and every vertex sees each color exactly once. -/
namespace OMA.S_arxiv_2504_19201

def endpoint {n m : ℕ} (u v : Fin m → Fin n) (d : Fin m × Bool) : Fin n :=
  if d.2 = true then v d.1 else u d.1

def bridgeless {n m : ℕ} (u v : Fin m → Fin n) : Prop :=
  ∀ e : Fin m, Relation.ReflTransGen
    (fun x y : Fin n => ∃ f : Fin m, f ≠ e ∧
      ((u f = x ∧ v f = y) ∨ (u f = y ∧ v f = x))) (u e) (v e)

def cubic {n m : ℕ} (u v : Fin m → Fin n) : Prop :=
  ∀ x : Fin n, (Finset.univ.filter (fun e : Fin m => u e = x ∨ v e = x)).card = 3

def fourMatchingCoverAfterExpansion {n m : ℕ} (u v : Fin m → Fin n)
    (S : Finset (Fin n)) : Prop :=
  ∃ C : Fin m → Finset (Fin 4),
  ∃ D : (Fin m × Bool) → (Fin m × Bool) → Finset (Fin 4),
    (∀ e, (C e).Nonempty) ∧
    (∀ d d' : Fin m × Bool, d ≠ d' →
      endpoint u v d = endpoint u v d' → endpoint u v d ∈ S →
      (D d d').Nonempty ∧ D d d' = D d' d) ∧
    (∀ x : Fin n, x ∉ S → ∀ i : Fin 4,
      (Finset.univ.filter (fun e : Fin m =>
        (u e = x ∨ v e = x) ∧ i ∈ C e)).card = 1) ∧
    (∀ d : Fin m × Bool, endpoint u v d ∈ S → ∀ i : Fin 4,
      (if i ∈ C d.1 then 1 else 0) +
        (Finset.univ.filter (fun d' : Fin m × Bool =>
          d' ≠ d ∧ endpoint u v d' = endpoint u v d ∧ i ∈ D d d')).card = 1)

theorem main : ∀ (n m : ℕ) (u v : Fin m → Fin n),
    (∀ e : Fin m, u e ≠ v e) → cubic u v → bridgeless u v →
    ∃ S : Finset (Fin n), 10 * S.card ≤ n ∧ fourMatchingCoverAfterExpansion u v S := by
  sorry

end OMA.S_arxiv_2504_19201
