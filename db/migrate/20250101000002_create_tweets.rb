class CreateTweets < ActiveRecord::Migration[7.0]
  def change
    create_table :tweets do |t|
      t.string :message, null: false
      t.integer :user_id, null: false, index: true

      t.timestamps
    end
    add_foreign_key :tweets, :users
  end
end
