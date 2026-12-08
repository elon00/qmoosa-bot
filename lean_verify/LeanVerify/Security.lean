import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_bot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_botMint st amt val = none := by
  simp [qmoosa_botMint, hLock]

theorem qmoosa_bot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_botUnitCostWei) : qmoosa_botMint st amt val = none := by
  unfold qmoosa_botMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_bot_zero_owner_rejected (st : ContractState) :
    qmoosa_botAcceptOwner st 0 = none := by
  simp [qmoosa_botAcceptOwner]
end LeanVerify
