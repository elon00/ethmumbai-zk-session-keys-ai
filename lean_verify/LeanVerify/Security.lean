import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_zk_session_keys_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_zk_session_keys_aiMint st amt val = none := by
  simp [ethmumbai_zk_session_keys_aiMint, hLock]

theorem ethmumbai_zk_session_keys_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_zk_session_keys_aiUnitCostWei) : ethmumbai_zk_session_keys_aiMint st amt val = none := by
  unfold ethmumbai_zk_session_keys_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_zk_session_keys_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_zk_session_keys_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_zk_session_keys_aiAcceptOwner]
end LeanVerify
