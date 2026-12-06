import LeanVerify.Transitions
namespace LeanVerify
def treasurx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treasurx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
