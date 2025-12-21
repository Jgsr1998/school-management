require "rails_helper"

RSpec.describe BatchPolicy, type: :policy do
  let(:batch) { Batch.new }

  it "allows school admin" do
    policy = BatchPolicy.new(User.new(role: :school_admin), batch)
    expect(policy.create?).to be true
  end

  it "denies student" do
    policy = BatchPolicy.new(User.new(role: :student), batch)
    expect(policy.create?).to be false
  end
end