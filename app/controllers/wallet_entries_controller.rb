class WalletEntriesController < ApplicationController
  def new
    @user = User.find(params[:user_id])
    @wallet_entry = WalletEntry.new
  end

  def create
    @user = User.find(params[:user_id])

    @wallet_entry = @user.wallet.wallet_entries.new(wallet_entry_params)

    if @wallet_entry.save
      redirect_to user_path(@user)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def wallet_entry_params
    params.require(:wallet_entry).permit(
      :amount,
      :entry_type,
      :description
    )
  end
end