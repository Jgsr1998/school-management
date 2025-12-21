require "rails_helper"

RSpec.describe CoursePolicy, type: :policy do
  let(:course) { Course.new }

  it "allows school admin" do
    policy = CoursePolicy.new(User.new(role: :school_admin), course)
    expect(policy.create?).to be true
  end
end