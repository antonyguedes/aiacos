class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs do |t|
      t.references :agent,          null: false, foreign_key: true
      t.references :policy,         null: true,  foreign_key: true
      t.text       :action_text,    null: false
      t.decimal    :score,          precision: 5, scale: 4
      t.string     :decision,       null: false  # "allow" ou "block"
      t.string     :backend_used
      t.timestamps
    end

    add_index :audit_logs, :decision
    add_index :audit_logs, :created_at
  end
end