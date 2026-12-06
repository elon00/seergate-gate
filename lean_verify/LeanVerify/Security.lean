import LeanVerify.Invariants
namespace LeanVerify
theorem seergate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seergate_gateMint st amt val = none := by
  simp [seergate_gateMint, hLock]

theorem seergate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seergate_gateUnitCostWei) : seergate_gateMint st amt val = none := by
  unfold seergate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem seergate_gate_zero_owner_rejected (st : ContractState) :
    seergate_gateAcceptOwner st 0 = none := by
  simp [seergate_gateAcceptOwner]
end LeanVerify
