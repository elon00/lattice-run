-- Grounded in lattice-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lattice_runUnitCostWei : Nat := 100000
def lattice_runMaxCap : Nat := 10000
def lattice_runDecimals : Nat := 18
inductive LatticeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
