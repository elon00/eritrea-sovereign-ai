import LeanVerify.Invariants
namespace LeanVerify
theorem eritrea_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : eritrea_sovereign_aiExecute st n c sig = none := by
  simp [eritrea_sovereign_aiExecute, hP]

theorem eritrea_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    eritrea_sovereign_aiExecute st n c false = none := by
  simp [eritrea_sovereign_aiExecute]

theorem eritrea_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : eritrea_sovereign_aiExecute st n c sig = none := by
  unfold eritrea_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
