-- Grounded in vulture-liquidator-bot (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def vulture_liquidator_botUnitCostWei : Nat := 100000
def vulture_liquidator_botMaxCap : Nat := 10000
def vulture_liquidator_botDecimals : Nat := 18
inductive VultureLiquidatorBotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
