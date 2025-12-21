class User < ApplicationRecord
  devise :database_authenticatable, :recoverable, :rememberable, :validatable
  enum(:role, {admin: 0, school_admin: 1, student: 2})
  has_many :schools, foreign_key: :school_admin_id, class_name: "School"
  has_many :enrollments, foreign_key: :student_id
end
