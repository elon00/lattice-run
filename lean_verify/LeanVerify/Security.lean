import LeanVerify.Invariants
namespace LeanVerify
theorem lattice_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lattice_runMint st amt val = none := by
  simp [lattice_runMint, hLock]

theorem lattice_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lattice_runUnitCostWei) : lattice_runMint st amt val = none := by
  unfold lattice_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattice_run_zero_owner_rejected (st : ContractState) :
    lattice_runAcceptOwner st 0 = none := by
  simp [lattice_runAcceptOwner]
end LeanVerify
