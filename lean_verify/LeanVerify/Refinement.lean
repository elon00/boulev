import LeanVerify.Correctness
namespace LeanVerify
def boulevInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (boulevMint boulevInit 2 (2 * boulevUnitCostWei)).isSome = true := by decide
example : boulevMint { boulevInit with locked := 2 } 1 boulevUnitCostWei = none := by decide
example : boulevAcceptOwner boulevInit 0 = none := by decide
end LeanVerify
