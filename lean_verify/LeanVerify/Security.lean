import LeanVerify.Invariants
namespace LeanVerify
theorem mach_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : machMint st amt val = none := by
  simp [machMint, hLock]

theorem mach_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * machUnitCostWei) : machMint st amt val = none := by
  unfold machMint
  simp [Nat.not_le_of_lt hUnder]

theorem mach_zero_owner_rejected (st : ContractState) :
    machAcceptOwner st 0 = none := by
  simp [machAcceptOwner]
end LeanVerify
