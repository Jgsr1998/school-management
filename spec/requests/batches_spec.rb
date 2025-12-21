require "rails_helper"

RSpec.describe "Batches", type: :request do
  let(:school_admin) { User.create!(email: "sa#{SecureRandom.hex}@test.com", password: "password", role: :school_admin) }
  let(:student) { User.create!(email: "s#{SecureRandom.hex}@test.com", password: "password", role: :student) }
  let(:school) { School.create!(name: "Test", address: "Addr", school_admin: school_admin) }
  let(:course) { Course.create!(name: "Course", school: school) }

  describe "POST /batches" do
    it "allows school admin to create batch" do
      sign_in school_admin, scope: :user

      post "/batches", params: {
        batch: { name: "Batch A", course_id: course.id }
      }

      expect(response).to have_http_status(:created)
    end
  end

  describe "GET /batches/:id/classmates" do
    let(:batch) { Batch.create!(name: "Batch", course: course) }

    before do
      Enrollment.create!(student: student, batch: batch)
    end

    it "allows enrolled student to view classmates" do
      sign_in student, scope: :user

      get "/batches/#{batch.id}/classmates"

      expect(response).to have_http_status(:ok)
    end
  end
end