require "rails_helper"

RSpec.describe "Preparing a session", type: :system do
  it "lets a user create, organize, print, and delete a check-in" do
    visit new_registration_path
    fill_in "Email address", with: "system@example.test"
    fill_in "Password (12 characters minimum)", with: "long-safe-password"
    fill_in "Password confirmation", with: "long-safe-password"
    click_button "Create space"

    click_link "New check-in"
    choose "Calm"
    fill_in "What matters most right now?", with: "A synthetic check-in topic"
    click_button "Create Check in"

    fill_in "Add a topic or question", with: "A synthetic agenda question"
    click_button "Add"
    expect(page).to have_text("A synthetic agenda question")

    click_button "Mark ready"
    expect(page).to have_text("Ready")

    visit print_check_in_path(CheckIn.last)
    expect(page).to have_text("A synthetic agenda question")

    visit check_in_path(CheckIn.last)
    click_button "Delete check-in"
    expect(page).to have_text("Check-in and its agenda were deleted")
  end
end
