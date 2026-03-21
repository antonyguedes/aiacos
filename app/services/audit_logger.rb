# app/services/audit_logger.rb
class AuditLogger
  def self.record(agent:, action_text:, decision:, score:, policy: nil, reason: nil)
    AuditLog.create!(
      agent:        agent,
      action_text:  action_text,
      decision:     decision,
      score:        score,
      policy:       policy,
      reason:       reason,
      backend_used: ENV.fetch("EMBEDDING_BACKEND", "local")
    )
  end
end