class CreateGameProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :game_profiles do |t|
      t.references :profile, null: false, foreign_key: true
      t.references :game, null: false, foreign_key: true
      t.string :rank
      t.string :role
      t.integer :hours_per_week

      t.timestamps
    end
    add_index :game_profiles, [:profile_id, :game_id], unique: true
  end
end
