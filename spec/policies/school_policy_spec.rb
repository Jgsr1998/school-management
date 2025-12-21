require "rails_helper"

RSpec.describe SchoolPolicy, type: :policy do
  it "allows admin" do
    policy = SchoolPolicy.new(User.new(role: :admin), :school)
    expect(policy.create?).to be true
  end

  it "denies student" do
    policy = SchoolPolicy.new(User.new(role: :student), :school)
    expect(policy.create?).to be false
  end
end