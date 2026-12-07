import LeanVerify.Invariants
namespace LeanVerify
theorem vulture_liquidator_bot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vulture_liquidator_botMint st amt val = none := by
  simp [vulture_liquidator_botMint, hLock]

theorem vulture_liquidator_bot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vulture_liquidator_botUnitCostWei) : vulture_liquidator_botMint st amt val = none := by
  unfold vulture_liquidator_botMint
  simp [Nat.not_le_of_lt hUnder]

theorem vulture_liquidator_bot_zero_owner_rejected (st : ContractState) :
    vulture_liquidator_botAcceptOwner st 0 = none := by
  simp [vulture_liquidator_botAcceptOwner]
end LeanVerify
