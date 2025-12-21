class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes
  protect_from_forgery with: :null_session

  include Pundit::Authorization
  
  before_action :authenticate_user!

  def authenticate_user!
    return if user_signed_in?
    render json: { error: "Unauthorized" }, status: :unauthorized
  end

  rescue_from Pundit::NotAuthorizedError do
    render json: { error: "Forbidden" }, status: :forbidden
  end
end
