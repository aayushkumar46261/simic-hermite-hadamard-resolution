import SimicHH

/-!
# Axiom Audit

Prints the axioms used by every headline theorem in `SimicHH`.
Run with: `lake env lean VerifyAxioms.lean`
Every theorem should depend only on standard Lean axioms:
`[propext, Classical.choice, Quot.sound]`.
-/

#print axioms SimicHH.hermite_hadamard_right
#print axioms SimicHH.simic_theorem1
#print axioms SimicHH.smoothAbs_contDiff
#print axioms SimicHH.smoothAbs_strictConvexOn
#print axioms SimicHH.simic_norm_forced
#print axioms SimicHH.simic_alpha_ge_quarter
#print axioms SimicHH.simic_open_problem_resolution
#print axioms SimicHH.simic_unique_optimal
#print axioms SimicHH.p2_contDiff
#print axioms SimicHH.p2_convexOn
#print axioms SimicHH.p2_ratio
#print axioms SimicHH.p2_beats_simic_bound
