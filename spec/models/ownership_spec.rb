require "rails_helper"

RSpec.describe "record ownership", type: :request do
  let(:owner) { User.create!(email_address: "owner@example.test", password: "long-safe-password", password_confirmation: "long-safe-password") }
  let(:other) { User.create!(email_address: "other@example.test", password: "another-safe-password", password_confirmation: "another-safe-password") }
  let(:private_check_in) { owner.check_ins.create!(matters_most: "Private synthetic note") }

  before do
    post session_path, params: { email_address: other.email_address, password: "another-safe-password" }
  end

  it "does not expose another user's check-in by guessed id" do
    get check_in_path(private_check_in)
    expect(response).to have_http_status(:not_found)
  end

  it "does not expose another user's print view" do
    get print_check_in_path(private_check_in)
    expect(response).to have_http_status(:not_found)
  end

  it "does not let another user mutate an agenda item" do
    item = private_check_in.agenda_items.create!(title: "Private topic")
    patch check_in_agenda_item_path(private_check_in, item), params: { agenda_item: { title: "Changed" } }
    expect(item.reload.title).to eq("Private topic")
  end
end
