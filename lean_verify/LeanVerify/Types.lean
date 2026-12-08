-- Grounded in qmoosa-bot (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, qmoosa_bot_launcher.py)
namespace LeanVerify
def qmoosa_botUnitCostWei : Nat := 100000
def qmoosa_botMaxCap : Nat := 10000
def qmoosa_botDecimals : Nat := 18
inductive QmoosaBotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
