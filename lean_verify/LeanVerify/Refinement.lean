import LeanVerify.Correctness
namespace LeanVerify
def vulture_liquidator_botInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vulture_liquidator_botMint vulture_liquidator_botInit 2 (2 * vulture_liquidator_botUnitCostWei)).isSome = true := by decide
example : vulture_liquidator_botMint { vulture_liquidator_botInit with locked := 2 } 1 vulture_liquidator_botUnitCostWei = none := by decide
example : vulture_liquidator_botAcceptOwner vulture_liquidator_botInit 0 = none := by decide
end LeanVerify
