import FC4388.Bridge

/-!
# Proposed finite targets for Erdős Problem 708

STAGING ONLY. This is an adapter candidate for the already-public proof
package, not a registered Left to Solve target or a checker submission.
It is intended to be checked inside the public proof package checkout
at commit 00fbb23c3084daa88ea420aa9c74177127d5283f, which supplies the import.
Do not open a proof PR until the exact targets are accepted by the catalogue
and their proof closures have been ported to the site's pinned toolchain.

Original finite upper-bound proofs: John Tripodo, AI-assisted.
Lower bounds: Erdős and Surányi (1959).
At-most definition: public Formal Conjectures proposal and the pending
Left to Solve statement repair (credit to their contributors).

Public proof package (Apache-2.0):
https://github.com/jjtripodo-lgtm/erdos-708-g4-g5/tree/00fbb23c3084daa88ea420aa9c74177127d5283f
Paper: https://hexagonmath.org/2611.00694v1
Existing statement repair:
https://github.com/lefttosolve2/open-math-agents/pull/27059

This wrapper has not been compiled in this session. The original public
package has a separate recorded Palomar mechanical verification.
The unrestricted asymptotic and exact coefficient-two conjectures remain open.
-/

namespace OMAProposed708

open scoped BigOperators

def SizeSuffices (n k : ℕ) : Prop :=
  ∀ A : Finset ℕ, A.card = n → (∀ a ∈ A, 2 ≤ a) →
    ∀ m : ℕ, 1 ≤ m →
      ∃ B : Finset ℕ, B ⊆ Finset.Ico m (m + A.sup id) ∧ B.card ≤ k ∧
        (∏ a ∈ A, a) ∣ (∏ b ∈ B, b)

theorem sizeSuffices_iff (n k : ℕ) :
    SizeSuffices n k ↔ Erdos708.HasCoveringSize n k := by
  rfl

theorem four : IsLeast {k : ℕ | SizeSuffices 4 k} 5 := by
  change IsLeast {k : ℕ | Erdos708.HasCoveringSize 4 k} 5
  exact Erdos708.isLeast_four

theorem five : IsLeast {k : ℕ | SizeSuffices 5 k} 6 := by
  change IsLeast {k : ℕ | Erdos708.HasCoveringSize 5 k} 6
  exact Erdos708.isLeast_five

end OMAProposed708
