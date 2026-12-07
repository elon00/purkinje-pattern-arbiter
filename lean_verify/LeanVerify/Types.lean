-- Grounded in purkinje-pattern-arbiter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def purkinje_pattern_arbiterUnitCostWei : Nat := 100000
def purkinje_pattern_arbiterMaxCap : Nat := 10000
def purkinje_pattern_arbiterDecimals : Nat := 18
inductive PurkinjePatternArbiterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
