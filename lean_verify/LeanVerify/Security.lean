import LeanVerify.Invariants
namespace LeanVerify
theorem echidnax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echidnaxMint st amt val = none := by
  simp [echidnaxMint, hLock]

theorem echidnax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echidnaxUnitCostWei) : echidnaxMint st amt val = none := by
  unfold echidnaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem echidnax_zero_owner_rejected (st : ContractState) :
    echidnaxAcceptOwner st 0 = none := by
  simp [echidnaxAcceptOwner]
end LeanVerify
