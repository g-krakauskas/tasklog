require "application_system_test_case"

class EntriesTest < ApplicationSystemTestCase
  setup do
    @entry = entries(:one)
  end

  test "visiting the index" do
    visit entries_url
    assert_selector "h1", text: "Entries"
  end

  test "should create entry" do
    visit entries_url
    click_on "New entry"

    fill_in "Eight", with: @entry.eight
    fill_in "Five", with: @entry.five
    fill_in "Four", with: @entry.four
    fill_in "Goal", with: @entry.goal
    fill_in "Nine", with: @entry.nine
    fill_in "One", with: @entry.one
    fill_in "Seven", with: @entry.seven
    fill_in "Six", with: @entry.six
    fill_in "Ten", with: @entry.ten
    fill_in "Three", with: @entry.three
    fill_in "Two", with: @entry.two
    fill_in "Week", with: @entry.week
    click_on "Create Entry"

    assert_text "Entry was successfully created"
    click_on "Back"
  end

  test "should update Entry" do
    visit entry_url(@entry)
    click_on "Edit this entry", match: :first

    fill_in "Eight", with: @entry.eight
    fill_in "Five", with: @entry.five
    fill_in "Four", with: @entry.four
    fill_in "Goal", with: @entry.goal
    fill_in "Nine", with: @entry.nine
    fill_in "One", with: @entry.one
    fill_in "Seven", with: @entry.seven
    fill_in "Six", with: @entry.six
    fill_in "Ten", with: @entry.ten
    fill_in "Three", with: @entry.three
    fill_in "Two", with: @entry.two
    fill_in "Week", with: @entry.week
    click_on "Update Entry"

    assert_text "Entry was successfully updated"
    click_on "Back"
  end

  test "should destroy Entry" do
    visit entry_url(@entry)
    click_on "Destroy this entry", match: :first

    assert_text "Entry was successfully destroyed"
  end
end
