import LeanVerify.Correctness
namespace LeanVerify
def globalsecureInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (globalsecureMint globalsecureInit 2 (2 * globalsecureUnitCostWei)).isSome = true := by decide
example : globalsecureMint { globalsecureInit with locked := 2 } 1 globalsecureUnitCostWei = none := by decide
example : globalsecureAcceptOwner globalsecureInit 0 = none := by decide
end LeanVerify
