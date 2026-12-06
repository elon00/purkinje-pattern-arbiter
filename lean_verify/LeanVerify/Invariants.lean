import LeanVerify.Transitions
namespace LeanVerify
def purkinje_pattern_arbiterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= purkinje_pattern_arbiterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
