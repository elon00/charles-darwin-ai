-- Grounded in charles-darwin-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def charles_darwin_aiUnitCostWei : Nat := 1
def charles_darwin_aiMaxCap : Nat := 10000
def charles_darwin_aiDecimals : Nat := 9
inductive CharlesDarwinAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
