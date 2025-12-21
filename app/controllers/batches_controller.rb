class BatchesController < ApplicationController
  def create
    batch = Batch.new(batch_params)
    authorize batch

    batch.save!
    render json: batch, status: :created
  end

  def classmates
    batch = Batch.find(params[:id])
    authorize batch, :classmates?

    render json: batch.students.select(:id, :name)
  end

  private

  def batch_params
    params.require(:batch).permit(:name, :course_id, :start_date, :end_date)
  end
end