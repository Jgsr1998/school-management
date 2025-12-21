FactoryBot.define do
  factory :student_progress do
    student { nil }
    batch { nil }
    percentage_completed { 1 }
  end
end
