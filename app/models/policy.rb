# app/models/policy.rb
class Policy < ApplicationRecord
  belongs_to :agent
  has_neighbors :embedding,
                dimensions: ENV.fetch("EMBEDDING_DIMENSIONS", "384").to_i

  POLICY_TYPES = %w[semantic budget rule llm].freeze

  validates :description, presence: true
  validates :policy_type, inclusion: { in: POLICY_TYPES }

  scope :active,    -> { where(active: true) }
  scope :semantic,  -> { where(policy_type: "semantic") }
  scope :budget,    -> { where(policy_type: "budget") }
  scope :rule,      -> { where(policy_type: "rule") }
  scope :llm,       -> { where(policy_type: "llm") }
end