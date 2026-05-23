class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.references :user, null: false, foreign_key: true, index: { unique: true }
      t.string :nickname, null: false
      t.integer :age
      t.string :gender
      t.string :country
      t.string :language
      t.boolean :voice_chat, default: false, null: false
      t.string :playstyle
      t.text :bio
      t.string :avatar_color, default: "#6366f1", null: false

      t.timestamps
    end
    add_index :profiles, :nickname, unique: true
  end
end
