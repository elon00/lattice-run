import LeanVerify.Correctness
namespace LeanVerify
def lattice_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lattice_runMint lattice_runInit 2 (2 * lattice_runUnitCostWei)).isSome = true := by decide
example : lattice_runMint { lattice_runInit with locked := 2 } 1 lattice_runUnitCostWei = none := by decide
example : lattice_runAcceptOwner lattice_runInit 0 = none := by decide
end LeanVerify
