import LeanVerify.Correctness
namespace LeanVerify
def bison_heavy_batcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bison_heavy_batcherMint bison_heavy_batcherInit 2 (2 * bison_heavy_batcherUnitCostWei)).isSome = true := by decide
example : bison_heavy_batcherMint { bison_heavy_batcherInit with locked := 2 } 1 bison_heavy_batcherUnitCostWei = none := by decide
example : bison_heavy_batcherAcceptOwner bison_heavy_batcherInit 0 = none := by decide
end LeanVerify
