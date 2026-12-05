import LeanVerify.Correctness
namespace LeanVerify
def wormxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wormxMint wormxInit 2 (2 * wormxUnitCostWei)).isSome = true := by decide
example : wormxMint { wormxInit with locked := 2 } 1 wormxUnitCostWei = none := by decide
example : wormxAcceptOwner wormxInit 0 = none := by decide
end LeanVerify
