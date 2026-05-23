class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :genre
      t.string :emoji

      t.timestamps
    end
    add_index :games, :slug, unique: true
  end
end
