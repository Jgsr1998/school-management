require "rails_helper"
require "securerandom"

RSpec.describe StudentProgress, type: :model do
  it "is valid with student and batch" do
    school_admin = User.create!(
      email: "admin_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :school_admin
    )

    student = User.create!(
      email: "student_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :student
    )

    school = School.create!(
      name: "Test School",
      address: "Test",
      school_admin: school_admin
    )

    course = Course.create!(
      name: "Test Course",
      school: school
    )

    batch = Batch.create!(
      name: "Test Batch",
      course: course
    )

    progress = StudentProgress.new(
      student: student,
      batch: batch,
      percentage_completed: 20
    )

    expect(progress).to be_valid
  end
end