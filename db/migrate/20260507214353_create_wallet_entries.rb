class CreateWalletEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :wallet_entries do |t|
      t.references :wallet, null: false, foreign_key: true
      t.decimal :amount
      t.string :entry_type
      t.string :description

      t.timestamps
    end
  end
end
