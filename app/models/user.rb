class User < ApplicationRecord
  has_one :wallet, dependent: :destroy

  after_create :create_user_wallet

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

  private

  def create_user_wallet
    Wallet.create(user: self)
  end
end