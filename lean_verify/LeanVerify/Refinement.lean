import LeanVerify.Correctness
namespace LeanVerify
def echidnaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echidnaxMint echidnaxInit 2 (2 * echidnaxUnitCostWei)).isSome = true := by decide
example : echidnaxMint { echidnaxInit with locked := 2 } 1 echidnaxUnitCostWei = none := by decide
example : echidnaxAcceptOwner echidnaxInit 0 = none := by decide
end LeanVerify
