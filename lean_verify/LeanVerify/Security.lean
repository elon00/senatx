import LeanVerify.Invariants
namespace LeanVerify
theorem senatx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : senatxMint st amt val = none := by
  simp [senatxMint, hLock]

theorem senatx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * senatxUnitCostWei) : senatxMint st amt val = none := by
  unfold senatxMint
  simp [Nat.not_le_of_lt hUnder]

theorem senatx_zero_owner_rejected (st : ContractState) :
    senatxAcceptOwner st 0 = none := by
  simp [senatxAcceptOwner]
end LeanVerify
