module PolicyEvaluators
  class BudgetEvaluator
    # extrai valores monetários de um texto
    MONEY_REGEX = /\$?\s*(\d+(?:[.,]\d+)?)\s*(?:dólares?|dollars?|reais?|USD|BRL)?/i

    def initialize(agent:, action_text:)
      @agent       = agent
      @action_text = action_text
    end

    def evaluate
      policies = Policy.active.budget.where(agent: @agent)
      return nil if policies.empty?

      action_value = extract_value(@action_text)
      return nil unless action_value

      policies.each do |policy|
        limit    = policy.rule_config["limit"].to_f
        currency = policy.rule_config["currency"] || "any"

        next unless limit > 0

        if action_value > limit
          return {
            decision: "block",
            score:    1.0,
            policy:   policy,
            reason:   "valor #{action_value} excede limite #{limit}"
          }
        end
      end

      nil  # nenhuma política de budget foi violada
    end

    private

    def extract_value(text)
      match = text.match(MONEY_REGEX)
      return nil unless match
      match[1].gsub(",", ".").to_f
    end
  end
end