class Wallet < ApplicationRecord
  belongs_to :user
  has_many :wallet_entries, dependent: :destroy

  def balance
    credits = wallet_entries.where(entry_type: "credit").sum(:amount)
    debits = wallet_entries.where(entry_type: "debit").sum(:amount)

    credits - debits
  end
end