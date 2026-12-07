import LeanVerify.Correctness
namespace LeanVerify
def spintronic_mram_registerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spintronic_mram_registerMint spintronic_mram_registerInit 2 (2 * spintronic_mram_registerUnitCostWei)).isSome = true := by decide
example : spintronic_mram_registerMint { spintronic_mram_registerInit with locked := 2 } 1 spintronic_mram_registerUnitCostWei = none := by decide
example : spintronic_mram_registerAcceptOwner spintronic_mram_registerInit 0 = none := by decide
end LeanVerify
