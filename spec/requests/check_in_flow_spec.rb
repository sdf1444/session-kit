require "rails_helper"

RSpec.describe "Check-in flow", type: :request do
  let(:user) { User.create!(email_address: "flow@example.test", password: "long-safe-password", password_confirmation: "long-safe-password") }

  before do
    post session_path, params: { email_address: user.email_address, password: "long-safe-password" }
  end

  it "creates, edits, exports, and deletes a check-in" do
    post check_ins_path, params: { check_in: { mood: "calm", matters_most: "Plan a synthetic agenda" } }
    check_in = user.check_ins.last
    expect(response).to redirect_to(check_in)

    patch check_in_path(check_in), params: { check_in: { mood: "okay", matters_most: "Updated note" } }
    expect(check_in.reload.matters_most).to eq("Updated note")

    post check_in_agenda_items_path(check_in), params: { agenda_item: { title: "Ask a synthetic question" } }
    expect(check_in.agenda_items.count).to eq(1)

    patch mark_ready_check_in_path(check_in)
    expect(check_in.reload).to be_agenda_ready_at

    get print_check_in_path(check_in)
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Ask a synthetic question")

    delete check_in_path(check_in)
    expect(CheckIn.exists?(check_in.id)).to be false
  end

  it "reorders agenda items without violating unique positions" do
    check_in = user.check_ins.create!
    first = check_in.agenda_items.create!(title: "First")
    second = check_in.agenda_items.create!(title: "Second")

    patch move_check_in_agenda_item_path(check_in, second, direction: "up")

    expect(first.reload.position).to eq(1)
    expect(second.reload.position).to eq(0)
  end

  it "signs out and redirects to the login page" do
    delete session_path

    expect(response).to redirect_to(new_session_path)
    get check_ins_path
    expect(response).to redirect_to(new_session_path)
  end
end
