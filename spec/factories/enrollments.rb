FactoryBot.define do
  factory :enrollment do
    student { nil }
    batch { nil }
    status { 1 }
  end
end
