class Enrollment < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :batch
  enum(:status, {pending: 0, approved: 1, rejected: 2})

  after_initialize do
    self.status ||= "pending"
  end
end
