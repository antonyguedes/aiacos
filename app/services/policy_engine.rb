# app/services/policy_engine.rb
class PolicyEngine
  def initialize(agent:, action_vector:, action_text:)
    @agent         = agent
    @action_vector = action_vector
    @action_text   = action_text
  end

  def evaluate
    # camada 1: budget (mais rápido, sem API)
    result = PolicyEvaluators::BudgetEvaluator.new(
      agent:       @agent,
      action_text: @action_text
    ).evaluate

    return result if result

    # camada 2: embedding semântico (sem API, local)
    result = PolicyEvaluators::SemanticEvaluator.new(
      agent:         @agent,
      action_vector: @action_vector
    ).evaluate

    return result if result

    # camada 3: LLM judge via Groq (só chega aqui se as outras passaram)
    result = PolicyEvaluators::LlmEvaluator.new(
      agent:       @agent,
      action_text: @action_text
    ).evaluate

    return result if result

    # nenhuma camada bloqueou
    { decision: "allow", score: 0.0, policy: nil, reason: "nenhuma política violada" }
  end
end