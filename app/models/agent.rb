class Agent < ApplicationRecord
  has_many :policies, dependent: :destroy
  has_many :audit_logs, dependent: :destroy

  validates :name,      presence: true
  validates :api_key,   presence: true, uniqueness: true
  validates :threshold, presence: true,
                        numericality: { greater_than: 0, less_than_or_equal_to: 1 }

  before_validation :generate_api_key, on: :create

  scope :active, -> { where(active: true) }

  private

  def generate_api_key
    self.api_key ||= SecureRandom.hex(32)
  end
end