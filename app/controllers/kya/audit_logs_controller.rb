module Kya
  class AuditLogsController < Kya::BaseController
    def index
      @audit_logs = AuditLog
        .recent
        .includes(:agent, :policy)
        .then { |q| params[:agent_id].present? ? q.where(agent_id: params[:agent_id]) : q }
        .then { |q| params[:decision].present? ? q.where(decision: params[:decision]) : q }
        .limit(100)
    end

    def show
      @audit_log = AuditLog.find(params[:id])
    end
  end
end