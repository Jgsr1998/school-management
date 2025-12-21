require "rails_helper"

RSpec.describe "Schools", type: :request do
  let(:admin) { User.create!(email: "admin_#{SecureRandom.hex(4)}@test.com", password: "password", role: :admin) }
  let(:school_admin) { User.create!(email: "school_admin_#{SecureRandom.hex(4)}@test.com", password: "password", role: :school_admin) }

  it "allows admin to create school" do
    sign_in admin, scope: :user

    post "/schools", params: { 
      school: {name: "Test School", address: "Test Address", school_admin_id: school_admin.id }
    }

    expect(response).to have_http_status(:created)
  end
end