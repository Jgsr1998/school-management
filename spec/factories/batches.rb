FactoryBot.define do
  factory :batch do
    name { "MyString" }
    start_date { "2025-12-21" }
    end_date { "2025-12-21" }
    course { nil }
  end
end
