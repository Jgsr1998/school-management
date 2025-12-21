require "rails_helper"
require "securerandom"

RSpec.describe Course, type: :model do
  it "belongs to a school" do
    admin = User.create!(
      email: "admin_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :school_admin
    )

    school = School.create!(
      name: "Test School",
      address: "Test",
      school_admin: admin
    )

    course = Course.new(
      name: "Test Course",
      school: school
    )

    expect(course).to be_valid
  end
end