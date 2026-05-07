class Api::WalletsController < ApplicationController
  protect_from_forgery with: :null_session

  def balance
    user = User.find(params[:user_id])

    render json: {
      balance: user.wallet.balance
    }
  end

def entries
  user = User.find(params[:user_id])

  entries = user.wallet.wallet_entries.order(created_at: :desc)

  if params[:start_date].present? && params[:end_date].present?
    entries = entries.where(
      created_at: params[:start_date].to_date.beginning_of_day..
                  params[:end_date].to_date.end_of_day
    )
  end

  render json: entries
end

  def create_entry
    user = User.find(params[:user_id])

    entry = user.wallet.wallet_entries.new(entry_params)

    if entry.save
      render json: entry, status: :created
    else
      render json: {
        errors: entry.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def entry_params
    params.permit(
      :amount,
      :entry_type,
      :description
    )
  end
end