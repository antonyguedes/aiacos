class AlertJob < ApplicationJob
  queue_as :default

  def perform(agent_id, action_text, score)
    agent = Agent.find(agent_id)

    Rails.logger.warn(
      "[AlertJob] BLOQUEADO | agente=#{agent.name} | score=#{score} | acao=#{action_text}"
    )

    # aqui você pode adicionar envio de email, webhook, Slack, etc.
    # AlertMailer.blocked_action(agent, action_text, score).deliver_now
  end
end