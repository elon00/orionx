import LeanVerify.Invariants
namespace LeanVerify
theorem orionx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : orionxMint st amt val = none := by
  simp [orionxMint, hLock]

theorem orionx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * orionxUnitCostWei) : orionxMint st amt val = none := by
  unfold orionxMint
  simp [Nat.not_le_of_lt hUnder]

theorem orionx_zero_owner_rejected (st : ContractState) :
    orionxAcceptOwner st 0 = none := by
  simp [orionxAcceptOwner]
end LeanVerify
