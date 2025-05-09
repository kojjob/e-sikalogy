require 'rails_helper'

RSpec.describe "stores/show", type: :view do
  before(:each) do
    assign(:store, Store.create!(
      name: "Name",
      subdomain: "Subdomain",
      custom_domain: "Custom Domain",
      timezone: "Timezone",
      currency: "Currency",
      active: false,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Subdomain/)
    expect(rendered).to match(/Custom Domain/)
    expect(rendered).to match(/Timezone/)
    expect(rendered).to match(/Currency/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(//)
  end
end
