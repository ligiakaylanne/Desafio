class Api::ApplicationController < ActionController::Base
  protect_from_forgery with: :null_session
  layout false

  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  private

  def not_found
    render json: { error: "not_found" }, status: :not_found
  end
end
