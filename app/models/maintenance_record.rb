class MaintenanceRecord < ApplicationRecord
  belongs_to :equipment
  validates :description, :performed_at, :equipment_id, presence: true
  validate :performed_at_cannot_be_in_the_future

  private

  def performed_at_cannot_be_in_the_future
    if performed_at.present? && performed_at > Time.current
      errors.add(:performed_at, "cannot be in the future. It happened, or it did not happen yet.")
    end
  end
end