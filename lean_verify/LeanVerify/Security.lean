import LeanVerify.Invariants
namespace LeanVerify
theorem treasurx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treasurx_gateMint st amt val = none := by
  simp [treasurx_gateMint, hLock]

theorem treasurx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treasurx_gateUnitCostWei) : treasurx_gateMint st amt val = none := by
  unfold treasurx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem treasurx_gate_zero_owner_rejected (st : ContractState) :
    treasurx_gateAcceptOwner st 0 = none := by
  simp [treasurx_gateAcceptOwner]
end LeanVerify
