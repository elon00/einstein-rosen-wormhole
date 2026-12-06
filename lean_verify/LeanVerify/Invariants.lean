import LeanVerify.Transitions
namespace LeanVerify
def einstein_rosen_wormholeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= einstein_rosen_wormholeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
