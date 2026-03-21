module Api
  class InterceptController < Api::BaseController
    def evaluate
      action_text = params[:action_text]

      if action_text.blank?
        render json: { error: "action_text é obrigatório" }, status: :unprocessable_entity
        return
      end

      result = IntentionFirewall.new(
        agent:       current_agent,
        action_text: action_text
      ).call

      status = result[:decision] == "allow" ? :ok : :forbidden

      render json: {
        decision:       result[:decision],
        score:          result[:score],
        threshold:      current_agent.threshold,
        matched_policy: policy_summary(result[:policy]),
        agent:          current_agent.name
      }, status: status
    end

    private

    def policy_summary(policy)
      return nil unless policy
      {
        id:          policy.id,
        description: policy.description
      }
    end
  end
end