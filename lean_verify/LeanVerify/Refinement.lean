import LeanVerify.Correctness
namespace LeanVerify
def deltaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deltaxMint deltaxInit 2 (2 * deltaxUnitCostWei)).isSome = true := by decide
example : deltaxMint { deltaxInit with locked := 2 } 1 deltaxUnitCostWei = none := by decide
example : deltaxAcceptOwner deltaxInit 0 = none := by decide
end LeanVerify
