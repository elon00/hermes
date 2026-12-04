import LeanVerify.Correctness
namespace LeanVerify
def hermesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermesMint hermesInit 2 (2 * hermesUnitCostWei)).isSome = true := by decide
example : hermesMint { hermesInit with locked := 2 } 1 hermesUnitCostWei = none := by decide
example : hermesAcceptOwner hermesInit 0 = none := by decide
end LeanVerify
