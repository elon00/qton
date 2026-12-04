import LeanVerify.Correctness
namespace LeanVerify
def qtonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qtonMint qtonInit 2 (2 * qtonUnitCostWei)).isSome = true := by decide
example : qtonMint { qtonInit with locked := 2 } 1 qtonUnitCostWei = none := by decide
example : qtonAcceptOwner qtonInit 0 = none := by decide
end LeanVerify
