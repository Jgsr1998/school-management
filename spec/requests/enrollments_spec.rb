require "rails_helper"

RSpec.describe "Enrollments", type: :request do
  let(:student) { User.create!(email: "st@test.com", password: "password", role: :student) }
  let(:admin) { User.create!(email: "sa@test.com", password: "password", role: :school_admin) }
  let(:school) { School.create!(name: "S", address: "A", school_admin: admin) }
  let(:course) { Course.create!(name: "C", school: school) }
  let(:batch) { Batch.create!(name: "B", course: course) }

  it "allows student to enroll" do
    sign_in student, scope: :user
    post "/enrollments", params: { batch_id: batch.id }

    expect(response).to have_http_status(:created)
  end
end