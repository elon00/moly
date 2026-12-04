import LeanVerify.Correctness
namespace LeanVerify
def molyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (molyMint molyInit 2 (2 * molyUnitCostWei)).isSome = true := by decide
example : molyMint { molyInit with locked := 2 } 1 molyUnitCostWei = none := by decide
example : molyAcceptOwner molyInit 0 = none := by decide
end LeanVerify
