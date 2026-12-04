import LeanVerify.Transitions
namespace LeanVerify
def echidnaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echidnaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
