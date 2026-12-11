import Mathlib

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 4 ≤ m →
    let q := 2 * m
    let R := MvPolynomial (Fin m) ℂ
    let potential : Fin q → R := fun j =>
      if h : j.val < m then MvPolynomial.X ⟨j.val, h⟩
      else
        -MvPolynomial.X ⟨2 * m - 1 - j.val, by
          have hj : j.val < 2 * m := j.isLt
          omega⟩
    let characteristicPolynomial : (Fin q → R) → Polynomial R := fun values =>
      let floquet : Matrix (Fin q) (Fin q) R := fun i j =>
        if i = j then values i
        else if (i.val + 1) % q = j.val ∨ (j.val + 1) % q = i.val then 1
        else 0
      ((floquet.map (Polynomial.C (R := R))) -
        (Polynomial.X : Polynomial R) • (1 : Matrix (Fin q) (Fin q) (Polynomial R))).det
    let difference := characteristicPolynomial potential - characteristicPolynomial (fun _ => 0)
    let invariant : Fin m → R := fun k =>
      (-1) ^ (q + (k.val + 1)) * difference.coeff (q - 2 * (k.val + 1))
    let spectralIdeal : Ideal R := Ideal.span (Set.range invariant)
    let multiplicity : (Fin m → ℂ) → ℕ := fun u =>
      let pointIdeal : Ideal R := Ideal.span (Set.range (fun j : Fin m =>
        MvPolynomial.X j - MvPolynomial.C (u j)))
      -- The degree from Corollary 4.7 bounds the length of each local factor.
      let degreeBound := 2 ^ m * m.factorial
      Module.finrank ℂ (R ⧸ (spectralIdeal ⊔ pointIdeal ^ degreeBound))
    let nonzeroSingular : (Fin m → ℂ) → Prop := fun u =>
      u ≠ 0 ∧ (∀ k : Fin m, MvPolynomial.eval u (invariant k) = 0) ∧
        1 < multiplicity u
    ∃ u : Fin m → ℂ, multiplicity u = 2 ^ (m - 2) ∧
      ∀ v : Fin m → ℂ, nonzeroSingular v ↔
        v = u ∨ v = -u ∨ v = (fun j => star (u j)) ∨ v = (fun j => -(star (u j)))
