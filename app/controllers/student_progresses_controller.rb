class StudentProgressesController < ApplicationController
  def show
    progress = StudentProgress.find(params[:id])
    authorize progress

    render json: progress
  end
end