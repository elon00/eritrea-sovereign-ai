import LeanVerify.Transitions
namespace LeanVerify
def eritrea_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= eritrea_sovereign_aiQuotaCap
end LeanVerify
