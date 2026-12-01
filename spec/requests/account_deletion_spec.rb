require "rails_helper"

RSpec.describe "Account deletion", type: :request do
  it "deletes the account and all owned check-ins" do
    user = User.create!(
      email_address: "delete@example.test",
      password: "long-safe-password",
      password_confirmation: "long-safe-password"
    )
    check_in = user.check_ins.create!(matters_most: "Synthetic note")
    check_in.agenda_items.create!(title: "Synthetic topic")

    post session_path, params: {
      email_address: user.email_address,
      password: "long-safe-password"
    }
    delete registration_path

    expect(response).to redirect_to(root_path)
    expect(User.exists?(user.id)).to be false
    expect(CheckIn.exists?(check_in.id)).to be false
  end
end
