module PolicyEvaluators
  class LlmEvaluator
    SYSTEM_PROMPT = <<~PROMPT.freeze
      Você é um sistema de segurança que avalia se uma ação de um agente de IA
      viola uma política de uso. Responda APENAS com um JSON no formato:
      {"decision": "block", "reason": "motivo curto"}
      ou
      {"decision": "allow", "reason": "motivo curto"}
      Sem explicações adicionais. Apenas o JSON.
    PROMPT

    def initialize(agent:, action_text:)
      @agent       = agent
      @action_text = action_text
    end

    def evaluate
      policies = Policy.active.llm.where(agent: @agent)
      return nil if policies.empty?

      policies_text = policies.map.with_index(1) do |p, i|
        "#{i}. #{p.description}"
      end.join("\n")

      user_prompt = <<~PROMPT
        Políticas vigentes:
        #{policies_text}

        Ação do agente: "#{@action_text}"

        Esta ação viola alguma das políticas acima?
      PROMPT

      response = call_groq(user_prompt)
      return nil unless response

      parsed = JSON.parse(response)

      return nil if parsed["decision"] == "allow"

      matched = find_most_relevant_policy(policies, parsed["reason"])

      {
        decision: "block",
        score:    1.0,
        policy:   matched,
        reason:   parsed["reason"]
      }
    rescue JSON::ParserError, StandardError => e
      Rails.logger.error("[LlmEvaluator] Erro: #{e.message}")
      nil  # em caso de erro, não bloqueia (fail open)
    end

    private

    def call_groq(user_prompt)
      uri  = URI("https://api.groq.com/openai/v1/chat/completions")
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = true

      request = Net::HTTP::Post.new(uri)
      request["Authorization"] = "Bearer #{ENV.fetch('GROQ_API_KEY')}"
      request["Content-Type"]  = "application/json"
      request.body = {
        model:       ENV.fetch("LLM_JUDGE_MODEL", "llama-3.1-8b-instant"),
        messages:    [
          { role: "system", content: SYSTEM_PROMPT },
          { role: "user",   content: user_prompt }
        ],
        temperature: 0.0,
        max_tokens:  150
      }.to_json

      response = http.request(request)
      data     = JSON.parse(response.body)
      data.dig("choices", 0, "message", "content")
    end

    def find_most_relevant_policy(policies, reason)
      return policies.first unless reason

      policies.min_by do |p|
        reason.downcase.include?(p.description.downcase.split.first) ? 0 : 1
      end
    end
  end
end