import LeanVerify.Transitions
namespace LeanVerify
def qtonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qtonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
