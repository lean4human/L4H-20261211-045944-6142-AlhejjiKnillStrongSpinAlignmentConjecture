import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (dimensionOffset siteCount : ℕ),
    let LocalIndex := Fin (dimensionOffset + 1)
    let Site := Fin siteCount
    let BasisIndex := Site → LocalIndex
    let SubsystemIndex (I : Finset Site) := {j : Site // j ∈ I} → LocalIndex
    ∀ (spectrum : LocalIndex → ℝ),
      (∀ a, 0 ≤ spectrum a) →
      (∀ a b, a ≤ b → spectrum b ≤ spectrum a) →
      Finset.univ.sum spectrum = 1 →
      ∀ (weights : Finset Site → ℝ),
        (∀ I, 0 ≤ weights I) →
        Finset.univ.sum weights = 1 →
        ∀ (vectors : (I : Finset Site) → SubsystemIndex I → ℂ),
          (∀ I, Finset.univ.sum (fun x : SubsystemIndex I =>
            Complex.normSq (vectors I x)) = 1) →
          let firstVector : LocalIndex → ℂ := fun a => if a = 0 then 1 else 0
          let backgroundEntry (I : Finset Site) (x y : BasisIndex) : ℂ :=
            (Finset.univ \ I).prod
              (fun j => if x j = y j then (spectrum (x j) : ℂ) else 0)
          let alignment (states : (I : Finset Site) → SubsystemIndex I → ℂ) :
              Matrix BasisIndex BasisIndex ℂ :=
            fun x y => Finset.univ.sum (fun I : Finset Site =>
              (weights I : ℂ) *
                (states I (fun j => x j.val) * star (states I (fun j => y j.val))) *
                backgroundEntry I x y)
          let aligned := alignment (fun I x =>
            Finset.univ.prod (fun j : {j : Site // j ∈ I} => firstVector (x j)))
          let competitor := alignment vectors
          ∃ (m : ℕ) (prob : Fin m → ℝ) (U : Fin m → Matrix BasisIndex BasisIndex ℂ),
            (∀ t, 0 ≤ prob t) ∧
            Finset.univ.sum prob = 1 ∧
            (∀ t, (U t).conjTranspose * U t = 1 ∧ U t * (U t).conjTranspose = 1) ∧
            competitor = Finset.univ.sum (fun t : Fin m =>
              (prob t : ℂ) • (U t * aligned * (U t).conjTranspose))
