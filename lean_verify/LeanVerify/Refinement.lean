import LeanVerify.Correctness
namespace LeanVerify
def charles_darwin_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (charles_darwin_aiMint charles_darwin_aiInit 2 (2 * charles_darwin_aiUnitCostWei)).isSome = true := by decide
example : charles_darwin_aiMint { charles_darwin_aiInit with locked := 2 } 1 charles_darwin_aiUnitCostWei = none := by decide
example : charles_darwin_aiAcceptOwner charles_darwin_aiInit 0 = none := by decide
end LeanVerify
