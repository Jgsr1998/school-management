require "rails_helper"
require "securerandom"

RSpec.describe Enrollment, type: :model do
  it "defaults to pending" do
    school_admin = User.create!(
      email: "admin_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :school_admin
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

    student = User.create!(
      email: "student_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :student
    )

    enrollment = Enrollment.create!(
      student: student,
      batch: batch
    )

    expect(enrollment.status).to eq("pending")
  end
end