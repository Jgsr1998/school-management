require "rails_helper"

RSpec.describe EnrollmentPolicy do
  subject { described_class }

  let(:admin)         { User.create!(email: "a#{SecureRandom.hex}@t.com", password: "password", role: :admin) }
  let(:school_admin)  { User.create!(email: "sa#{SecureRandom.hex}@t.com", password: "password", role: :school_admin) }
  let(:student)       { User.create!(email: "s#{SecureRandom.hex}@t.com", password: "password", role: :student) }
  let(:other_student) { User.create!(email: "os#{SecureRandom.hex}@t.com", password: "password", role: :student) }

  let(:school) { School.create!(name: "Test", address: "Addr", school_admin: school_admin) }
  let(:course) { Course.create!(name: "Course", school: school) }
  let(:batch)  { Batch.create!(name: "Batch", course: course) }

  let(:enrollment) do
    Enrollment.create!(student: student, batch: batch, status: :pending)
  end

  describe "#create?" do
    it "allows student to enroll" do
      expect(subject).to permit(student, Enrollment.new(student: student, batch: batch))
    end

    it "denies duplicate enrollment" do
      Enrollment.create!(student: student, batch: batch)
      expect(subject).not_to permit(student, Enrollment.new(student: student, batch: batch))
    end
  end

  describe "#approve?" do
    it "allows school admin" do
      expect(subject).to permit(school_admin, enrollment)
    end

    it "denies student" do
      expect(subject).not_to permit(student, enrollment)
    end
  end
end