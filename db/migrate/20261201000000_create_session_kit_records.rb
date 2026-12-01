class CreateSessionKitRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email_address, null: false
      t.string :password_digest, null: false
      t.timestamps
    end
    add_index :users, "LOWER(email_address)", unique: true, name: "index_users_on_lower_email_address"

    create_table :check_ins do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.string :mood
      t.text :note, null: false, default: ""
      t.text :matters_most, null: false, default: ""
      t.datetime :agenda_ready_at
      t.timestamps
    end
    add_check_constraint :check_ins, "mood IS NULL OR mood IN ('calm', 'okay', 'low', 'anxious', 'energized')",
      name: "check_ins_mood_is_supported"
    add_check_constraint :check_ins, "char_length(note) <= 2000 AND char_length(matters_most) <= 2000",
      name: "check_ins_text_is_within_limit"

    create_table :agenda_items do |t|
      t.references :check_in, null: false, foreign_key: { on_delete: :cascade }
      t.string :title, null: false
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_check_constraint :agenda_items, "char_length(title) <= 300",
      name: "agenda_items_title_is_within_limit"
    add_check_constraint :agenda_items, "position >= 0",
      name: "agenda_items_position_is_nonnegative"
    add_index :agenda_items, [:check_in_id, :position], unique: true,
      name: "index_agenda_items_on_check_in_and_position"
  end
end
