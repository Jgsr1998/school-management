class SchoolsController < ApplicationController
  def create
    authorize :school, :create?

    school = School.create!(school_params)
    render json: school, status: :created
  end

  private

  def school_params
    params.require(:school).permit(:name, :address, :school_admin_id)
  end
end