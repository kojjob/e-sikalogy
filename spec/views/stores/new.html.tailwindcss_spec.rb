require 'rails_helper'

RSpec.describe "stores/new", type: :view do
  before(:each) do
    assign(:store, Store.new(
      name: "MyString",
      subdomain: "MyString",
      custom_domain: "MyString",
      timezone: "MyString",
      currency: "MyString",
      active: false,
      user: nil
    ))
  end

  it "renders new store form" do
    render

    assert_select "form[action=?][method=?]", stores_path, "post" do
      assert_select "input[name=?]", "store[name]"

      assert_select "input[name=?]", "store[subdomain]"

      assert_select "input[name=?]", "store[custom_domain]"

      assert_select "input[name=?]", "store[timezone]"

      assert_select "input[name=?]", "store[currency]"

      assert_select "input[name=?]", "store[active]"

      assert_select "input[name=?]", "store[user_id]"
    end
  end
end
