class CreateLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.references :from_user, null: false, foreign_key: { to_table: :users }
      t.references :to_user,   null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
    add_index :likes, [:from_user_id, :to_user_id], unique: true
  end
end
