class StudentProgress < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :batch
end
