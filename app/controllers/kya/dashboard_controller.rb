module Kya
  class DashboardController < Kya::BaseController
    def index
      @agents      = Agent.all.order(created_at: :desc)
      @total_logs  = AuditLog.count
      @blocked     = AuditLog.blocked.count
      @allowed     = AuditLog.allowed.count
      @recent_logs = AuditLog.recent.limit(10).includes(:agent, :policy)
    end
  end
end