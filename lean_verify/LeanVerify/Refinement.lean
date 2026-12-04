import LeanVerify.Correctness
namespace LeanVerify
def veloxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veloxMint veloxInit 2 (2 * veloxUnitCostWei)).isSome = true := by decide
example : veloxMint { veloxInit with locked := 2 } 1 veloxUnitCostWei = none := by decide
example : veloxAcceptOwner veloxInit 0 = none := by decide
end LeanVerify
