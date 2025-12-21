require "rails_helper"

RSpec.describe Batch, type: :model do
  it "is a valid model" do
    expect(Batch.new).to be_a(Batch)
  end
end