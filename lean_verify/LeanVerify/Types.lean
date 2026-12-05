-- Grounded in tourney (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tourneyUnitCostWei : Nat := 100000
def tourneyMaxCap : Nat := 10000
def tourneyDecimals : Nat := 18
inductive TourneyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
