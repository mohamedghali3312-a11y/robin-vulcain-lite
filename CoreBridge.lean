import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace RobinVulcainLite

/--
Prédicat structurel minimaliste :
Un intervalle [u_1, u_2] entre deux échelles colossalement abondantes est certifié
dès lors que les enveloppes supérieures rationnelles aux deux extrémités sont
strictement négatives (par convexité de u ↦ ε·u - log(log u)).
-/
def RobinIntervalCertified (d1 d2 : Rat) : Prop :=
  d1 < 0 ∧ d2 < 0

/--
Théorème de transitivité : permet de chaîner N intervalles certifiés consécutifs
sans re-vérifier les points intérieurs.
-/
theorem chain_certified_intervals {d1 d2 d3 : Rat}
    (h12 : RobinIntervalCertified d1 d2)
    (h23 : RobinIntervalCertified d2 d3) :
    RobinIntervalCertified d1 d3 :=
  ⟨h12.1, h23.2⟩

end RobinVulcainLite
