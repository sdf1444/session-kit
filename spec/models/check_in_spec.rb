require "rails_helper"

RSpec.describe CheckIn, type: :model do
  let(:user) { User.create!(email_address: "owner@example.test", password: "long-safe-password", password_confirmation: "long-safe-password") }

  it "allows every entry to be blank" do
    expect(described_class.new(user: user)).to be_valid
  end

  it "rejects unsupported moods" do
    expect(described_class.new(user: user, mood: "unknown")).not_to be_valid
  end

  it "will not mark an empty agenda ready" do
    check_in = described_class.create!(user: user)
    expect(check_in.mark_ready!).to be false
  end
end
