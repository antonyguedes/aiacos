# app/services/intention_firewall.rb
class IntentionFirewall
  def initialize(agent:, action_text:)
    @agent       = agent
    @action_text = action_text
  end

  def call
    action_vector = EmbeddingPipeline.generate(@action_text)

    result = PolicyEngine.new(
      agent:         @agent,
      action_vector: action_vector,
      action_text:   @action_text
    ).evaluate

    AuditLogger.record(
      agent:       @agent,
      action_text: @action_text,
      decision:    result[:decision],
      score:       result[:score],
      policy:      result[:policy]
    )

    AlertJob.perform_later(@agent.id, @action_text, result[:score]) if result[:decision] == "block"

    result
  end
end