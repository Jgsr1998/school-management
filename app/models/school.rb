class School < ApplicationRecord
  belongs_to :school_admin, class_name: "User"
  has_many :courses
  validate :school_admin_must_have_correct_role

  def school_admin_must_have_correct_role
    return if school_admin&.school_admin?

    errors.add(:school_admin, "must be a School Admin")
  end
end
