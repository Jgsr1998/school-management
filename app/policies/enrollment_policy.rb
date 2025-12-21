class EnrollmentPolicy < ApplicationPolicy
  def create?
    user.student? &&
      !record.batch.enrollments.exists?(student_id: user.id)
  end

  def approve?
    user.school_admin? &&
      record.pending? &&
      record.school_id == user.school_id
  end

  def reject?
    approve?
  end
end