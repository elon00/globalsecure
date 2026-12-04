import LeanVerify.Invariants
namespace LeanVerify
theorem globalsecure_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : globalsecureMint st amt val = none := by
  simp [globalsecureMint, hLock]

theorem globalsecure_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * globalsecureUnitCostWei) : globalsecureMint st amt val = none := by
  unfold globalsecureMint
  simp [Nat.not_le_of_lt hUnder]

theorem globalsecure_zero_owner_rejected (st : ContractState) :
    globalsecureAcceptOwner st 0 = none := by
  simp [globalsecureAcceptOwner]
end LeanVerify
