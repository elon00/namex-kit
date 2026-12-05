import LeanVerify.Correctness
namespace LeanVerify
def namex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (namex_kitMint namex_kitInit 2 (2 * namex_kitUnitCostWei)).isSome = true := by decide
example : namex_kitMint { namex_kitInit with locked := 2 } 1 namex_kitUnitCostWei = none := by decide
example : namex_kitAcceptOwner namex_kitInit 0 = none := by decide
end LeanVerify
