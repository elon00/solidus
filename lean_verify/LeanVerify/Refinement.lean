import LeanVerify.Correctness
namespace LeanVerify
def solidusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solidusMint solidusInit 2 (2 * solidusUnitCostWei)).isSome = true := by decide
example : solidusMint { solidusInit with locked := 2 } 1 solidusUnitCostWei = none := by decide
example : solidusAcceptOwner solidusInit 0 = none := by decide
end LeanVerify
