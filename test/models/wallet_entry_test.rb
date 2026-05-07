require "test_helper"

class WalletEntryTest < ActiveSupport::TestCase
  test "should not allow debit greater than balance" do
    user = User.create!(
      name: "Ligia",
      email: "ligia@test.com"
    )

    entry = user.wallet.wallet_entries.new(
      amount: 100,
      entry_type: "debit",
      description: "Purchase"
    )

    assert_not entry.save
  end
end