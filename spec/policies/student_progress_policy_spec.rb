require "rails_helper"

RSpec.describe StudentProgressPolicy, type: :policy do
  let(:progress) { StudentProgress.new(student_id: 1) }

  it "allows owner" do
    policy = StudentProgressPolicy.new(User.new(id: 1, role: :student), progress)
    expect(policy.show?).to be true
  end
end