class WalletEntry < ApplicationRecord
  belongs_to :wallet

  validates :amount, presence: true
  validates :entry_type, inclusion: { in: %w[credit debit] }

  validate :sufficient_balance

  private

  def sufficient_balance
    return unless entry_type == "debit"

    if wallet.balance < amount
      errors.add(:amount, "Insufficient balance")
    end
  end
end