require "rails_helper"

RSpec.describe User, type: :model do
  it "is valid with valid attributes" do
    user = User.new(
      email: "test@test.com",
      password: "password",
      role: :student,
      name: "Test User"
    )

    expect(user).to be_valid
  end

  it "defines roles correctly" do
    expect(User.roles.keys).to include("admin", "school_admin", "student")
  end
end