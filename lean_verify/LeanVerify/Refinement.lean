import LeanVerify.Correctness
namespace LeanVerify
def purkinje_pattern_arbiterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (purkinje_pattern_arbiterMint purkinje_pattern_arbiterInit 2 (2 * purkinje_pattern_arbiterUnitCostWei)).isSome = true := by decide
example : purkinje_pattern_arbiterMint { purkinje_pattern_arbiterInit with locked := 2 } 1 purkinje_pattern_arbiterUnitCostWei = none := by decide
example : purkinje_pattern_arbiterAcceptOwner purkinje_pattern_arbiterInit 0 = none := by decide
end LeanVerify
