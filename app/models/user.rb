class User < ApplicationRecord
  enum :role, { member: "member", admin: "admin" }, default: "member", validate: true

  has_secure_password
  has_many :check_ins, dependent: :destroy, inverse_of: :user

  before_validation :normalize_email_address

  validates :email_address, presence: true, uniqueness: { case_sensitive: false }
  validates :password, length: { minimum: 12 }, if: -> { new_record? || password.present? }

  private

  def normalize_email_address
    self.email_address = email_address.to_s.strip.downcase
  end
end
