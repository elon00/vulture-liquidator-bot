import LeanVerify.Security
namespace LeanVerify
theorem vulture_liquidator_bot_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vulture_liquidator_botMint st amt val = some st') :
    st'.totalSupply <= vulture_liquidator_botMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vulture_liquidator_botMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vulture_liquidator_bot_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vulture_liquidator_botMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vulture_liquidator_botMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
