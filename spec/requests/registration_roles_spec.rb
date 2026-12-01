require "rails_helper"

RSpec.describe "Registration roles", type: :request do
  it "does not allow public registration to assign the admin role" do
    post registration_path, params: {
      user: {
        email_address: "new-member@example.test",
        password: "long-safe-password",
        password_confirmation: "long-safe-password",
        role: "admin"
      }
    }

    expect(response).to redirect_to(check_ins_path)
    expect(User.find_by!(email_address: "new-member@example.test")).to be_member
  end
end
