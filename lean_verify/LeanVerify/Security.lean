import LeanVerify.Invariants
namespace LeanVerify
theorem bison_heavy_batcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bison_heavy_batcherMint st amt val = none := by
  simp [bison_heavy_batcherMint, hLock]

theorem bison_heavy_batcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bison_heavy_batcherUnitCostWei) : bison_heavy_batcherMint st amt val = none := by
  unfold bison_heavy_batcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem bison_heavy_batcher_zero_owner_rejected (st : ContractState) :
    bison_heavy_batcherAcceptOwner st 0 = none := by
  simp [bison_heavy_batcherAcceptOwner]
end LeanVerify
