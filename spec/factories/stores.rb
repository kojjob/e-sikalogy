FactoryBot.define do
  factory :store do
    name { "MyString" }
    subdomain { "MyString" }
    custom_domain { "MyString" }
    timezone { "MyString" }
    currency { "MyString" }
    active { false }
    user { nil }
  end
end
