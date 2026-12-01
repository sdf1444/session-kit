class CheckIn < ApplicationRecord
  MOODS = %w[calm okay low anxious energized].freeze

  belongs_to :user, inverse_of: :check_ins
  has_many :agenda_items, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :check_in

  validates :mood, inclusion: { in: MOODS }, allow_nil: true
  validates :note, :matters_most, length: { maximum: 2_000 }

  def mark_ready!
    if agenda_items.exists?
      update!(agenda_ready_at: Time.current)
      true
    else
      false
    end
  end
end
