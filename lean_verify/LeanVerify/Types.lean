-- Grounded in florin (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def florinUnitCostWei : Nat := 1
def florinMaxCap : Nat := 10000
def florinDecimals : Nat := 9
inductive FlorinErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
