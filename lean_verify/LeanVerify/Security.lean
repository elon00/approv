import LeanVerify.Invariants
namespace LeanVerify
theorem approv_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : approvMint st amt val = none := by
  simp [approvMint, hLock]

theorem approv_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * approvUnitCostWei) : approvMint st amt val = none := by
  unfold approvMint
  simp [Nat.not_le_of_lt hUnder]

theorem approv_zero_owner_rejected (st : ContractState) :
    approvAcceptOwner st 0 = none := by
  simp [approvAcceptOwner]
end LeanVerify
