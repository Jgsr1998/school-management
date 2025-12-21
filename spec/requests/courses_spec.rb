require "rails_helper"

RSpec.describe "Courses", type: :request do
  let(:admin) { User.create!(email: "s@test.com", password: "password", role: :school_admin) }
  let(:school) { School.create!(name: "S", address: "A", school_admin: admin) }

  it "allows school admin" do
    sign_in admin, scope: :user

    post "/courses", params: {
      course: { name: "Rails", school_id: school.id }
    }

    expect(response).to have_http_status(:created)
  end
end