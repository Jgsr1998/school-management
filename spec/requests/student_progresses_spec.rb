require "rails_helper"

RSpec.describe "StudentProgresses", type: :request do
  let(:student) { User.create!(email: "st@test.com", password: "password", role: :student) }
  let(:school_admin) { User.create!(email: "sa@test.com", password: "password", role: :school_admin) }
  let(:school) { School.create!(name: "S", address: "A", school_admin: school_admin) }
  let(:course) { Course.create!(name: "C", school: school) }
  let(:batch)  { Batch.create!(name: "B", course: course) }
  let(:progress) { StudentProgress.create!(student: student, batch: batch, percentage_completed: 50) }

  it "allows student to view own progress" do
    sign_in student, scope: :user

    get "/student_progresses/#{progress.id}"

    expect(response).to have_http_status(:ok)
  end
end