import LeanVerify.Correctness
namespace LeanVerify
def plonky_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plonky_lensMint plonky_lensInit 2 (2 * plonky_lensUnitCostWei)).isSome = true := by decide
example : plonky_lensMint { plonky_lensInit with locked := 2 } 1 plonky_lensUnitCostWei = none := by decide
example : plonky_lensAcceptOwner plonky_lensInit 0 = none := by decide
end LeanVerify
