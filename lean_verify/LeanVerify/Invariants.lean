import LeanVerify.Transitions
namespace LeanVerify
def approvSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= approvMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
