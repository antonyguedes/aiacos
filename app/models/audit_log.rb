class AuditLog < ApplicationRecord
  belongs_to :agent
  belongs_to :policy, optional: true

  validates :action_text, presence: true
  validates :decision,    presence: true,
                          inclusion: { in: %w[allow block] }

  scope :blocked,  -> { where(decision: "block") }
  scope :allowed,  -> { where(decision: "allow") }
  scope :recent,   -> { order(created_at: :desc) }
end