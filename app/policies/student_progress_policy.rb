class StudentProgressPolicy < ApplicationPolicy
  def show?
    user.student? && record.student_id == user.id
  end
end