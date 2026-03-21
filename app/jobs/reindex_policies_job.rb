class ReindexPoliciesJob < ApplicationJob
  queue_as :default

  def perform(agent_id = nil)
    policies = agent_id ? Policy.where(agent_id: agent_id) : Policy.all
    policies = policies.active

    total    = policies.count
    success  = 0
    failed   = 0

    policies.find_each do |policy|
      new_embedding = EmbeddingPipeline.generate(policy.description)
      policy.update!(embedding: new_embedding)
      success += 1
    rescue => e
      failed += 1
      Rails.logger.error("[ReindexPoliciesJob] Falha na policy #{policy.id}: #{e.message}")
    end

    Rails.logger.info("[ReindexPoliciesJob] Concluído: #{success}/#{total} reindexadas, #{failed} falhas")
  end
end