import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_zk_session_keys_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_zk_session_keys_aiMint ethmumbai_zk_session_keys_aiInit 2 (2 * ethmumbai_zk_session_keys_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_zk_session_keys_aiMint { ethmumbai_zk_session_keys_aiInit with locked := 2 } 1 ethmumbai_zk_session_keys_aiUnitCostWei = none := by decide
example : ethmumbai_zk_session_keys_aiAcceptOwner ethmumbai_zk_session_keys_aiInit 0 = none := by decide
end LeanVerify
