class CoursesController < ApplicationController
  def create
    course = Course.new(course_params)
    authorize course

    course.save!
    render json: course, status: :created
  end

  private

  def course_params
    params.require(:course).permit(:name, :description, :school_id)
  end
end