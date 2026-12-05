-- Grounded in ethmumbai-zk-session-keys-ai (contracts/EMKEYSProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_zk_session_keys_aiUnitCostWei : Nat := 100000
def ethmumbai_zk_session_keys_aiMaxCap : Nat := 10000
def ethmumbai_zk_session_keys_aiDecimals : Nat := 9
inductive EthmumbaiZkSessionKeysAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
