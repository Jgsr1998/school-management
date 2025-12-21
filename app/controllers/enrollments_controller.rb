class EnrollmentsController < ApplicationController
  def create
    enrollment = current_user.enrollments.new(
      batch_id: params[:batch_id],
      status: :pending
    )

    authorize enrollment
    enrollment.save!

    render json: enrollment, status: :created
  end

  def approve
    enrollment = Enrollment.find(params[:id])
    authorize enrollment, :approve?

    enrollment.approved!
    render json: { message: "Approved" }
  end

  def reject
    enrollment = Enrollment.find(params[:id])
    authorize enrollment, :reject?

    enrollment.rejected!
    render json: { message: "Rejected" }
  end
end