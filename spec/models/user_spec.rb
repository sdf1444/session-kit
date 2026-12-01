require "rails_helper"

RSpec.describe User, type: :model do
  it "defaults new accounts to the member role" do
    user = described_class.new

    expect(user).to be_member
  end

  it "supports the admin role without changing record ownership" do
    user = described_class.create!(
      email_address: "admin@example.test",
      password: "long-safe-password",
      password_confirmation: "long-safe-password",
      role: :admin
    )

    expect(user).to be_admin
    expect(user.check_ins).to be_empty
  end
end
