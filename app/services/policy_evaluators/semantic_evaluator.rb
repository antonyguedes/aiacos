module PolicyEvaluators
  class SemanticEvaluator
    def initialize(agent:, action_vector:)
      @agent         = agent
      @action_vector = action_vector
    end

    def evaluate
      policies = Policy.active.semantic.where(agent: @agent)
      return nil if policies.empty?

      nearest = policies
        .nearest_neighbors(:embedding, @action_vector, distance: "cosine")
        .first(3)

      return nil if nearest.empty?

      best       = nearest.first
      similarity = 1.0 - best.neighbor_distance.to_f

      return nil if similarity < @agent.threshold.to_f

      {
        decision: "block",
        score:    similarity.round(4),
        policy:   best,
        reason:   "similaridade semântica #{similarity.round(2)} >= threshold #{@agent.threshold}"
      }
    end
  end
end