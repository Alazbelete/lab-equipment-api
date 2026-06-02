class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  validates :name, :serial_number, :status, :category_id, presence: true
  validates :status, inclusion: { in: %w[available in_use maintenance], message: "%{value} is not a valid status" }
  validates :serial_number, uniqueness: true, format: { with: /\A[A-Z]{3}-\d{3}\z/, message: "must match format XXX-NNN (e.g., LAP-001)" }
  validate :name_must_be_real

  private

  def name_must_be_real
    if name.present?
      if name.length < 3
        errors.add(:name, "must be at least 3 characters")
      elsif !name.match?(/[a-zA-Z]/)
        errors.add(:name, "must contain at least one letter")
      end
    end
  end
end