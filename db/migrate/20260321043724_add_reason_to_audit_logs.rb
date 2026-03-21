class AddReasonToAuditLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :audit_logs, :reason, :text
  end
end
