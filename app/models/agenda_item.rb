class AgendaItem < ApplicationRecord
  belongs_to :check_in, inverse_of: :agenda_items

  before_validation :assign_position, on: :create

  validates :title, presence: true, length: { maximum: 300 }
  validates :position, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :position, uniqueness: { scope: :check_in_id }

  private

  def assign_position
    highest_position = check_in.agenda_items.maximum(:position)
    self.position = highest_position.nil? ? 0 : highest_position + 1
  end
end
