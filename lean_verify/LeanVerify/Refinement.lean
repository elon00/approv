import LeanVerify.Correctness
namespace LeanVerify
def approvInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (approvMint approvInit 2 (2 * approvUnitCostWei)).isSome = true := by decide
example : approvMint { approvInit with locked := 2 } 1 approvUnitCostWei = none := by decide
example : approvAcceptOwner approvInit 0 = none := by decide
end LeanVerify
