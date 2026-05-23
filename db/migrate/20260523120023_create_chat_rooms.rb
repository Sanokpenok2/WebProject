class CreateChatRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :chat_rooms do |t|
      t.references :match, null: false, foreign_key: true, index: { unique: true }

      t.timestamps
    end
  end
end
