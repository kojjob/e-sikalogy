require 'rails_helper'

RSpec.describe "stores/index", type: :view do
  before(:each) do
    assign(:stores, [
      Store.create!(
        name: "Name",
        subdomain: "Subdomain",
        custom_domain: "Custom Domain",
        timezone: "Timezone",
        currency: "Currency",
        active: false,
        user: nil
      ),
      Store.create!(
        name: "Name",
        subdomain: "Subdomain",
        custom_domain: "Custom Domain",
        timezone: "Timezone",
        currency: "Currency",
        active: false,
        user: nil
      )
    ])
  end

  it "renders a list of stores" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Subdomain".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Custom Domain".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Timezone".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Currency".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
