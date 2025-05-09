require 'rails_helper'

RSpec.describe "categories/new", type: :view do
  before(:each) do
    assign(:category, Category.new(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      parent: nil,
      store: nil
    ))
  end

  it "renders new category form" do
    render

    assert_select "form[action=?][method=?]", categories_path, "post" do
      assert_select "input[name=?]", "category[name]"

      assert_select "input[name=?]", "category[slug]"

      assert_select "textarea[name=?]", "category[description]"

      assert_select "input[name=?]", "category[parent_id]"

      assert_select "input[name=?]", "category[store_id]"
    end
  end
end
