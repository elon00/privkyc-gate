import LeanVerify.Invariants
namespace LeanVerify
theorem privkyc_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privkyc_gateMint st amt val = none := by
  simp [privkyc_gateMint, hLock]

theorem privkyc_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privkyc_gateUnitCostWei) : privkyc_gateMint st amt val = none := by
  unfold privkyc_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem privkyc_gate_zero_owner_rejected (st : ContractState) :
    privkyc_gateAcceptOwner st 0 = none := by
  simp [privkyc_gateAcceptOwner]
end LeanVerify
