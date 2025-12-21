require "rails_helper"
require "securerandom"

RSpec.describe School, type: :model do
  it "is valid with a school admin" do
    admin = User.create!(
      email: "school_admin_#{SecureRandom.hex(4)}@test.com",
      password: "password",
      role: :school_admin
    )

    school = School.new(
      name: "Test School",
      address: "Test Address",
      school_admin: admin
    )

    expect(school).to be_valid
  end
end