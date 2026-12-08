import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_botInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_botMint qmoosa_botInit 2 (2 * qmoosa_botUnitCostWei)).isSome = true := by decide
example : qmoosa_botMint { qmoosa_botInit with locked := 2 } 1 qmoosa_botUnitCostWei = none := by decide
example : qmoosa_botAcceptOwner qmoosa_botInit 0 = none := by decide
end LeanVerify
