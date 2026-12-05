import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_zk_session_keys_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_zk_session_keys_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
