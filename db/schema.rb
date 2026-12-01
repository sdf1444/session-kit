# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_01_203000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "agenda_items", force: :cascade do |t|
    t.bigint "check_in_id", null: false
    t.string "title", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["check_in_id"], name: "index_agenda_items_on_check_in_id"
    t.check_constraint "\"position\" >= 0", name: "agenda_items_position_is_nonnegative"
    t.check_constraint "char_length(title::text) <= 300", name: "agenda_items_title_is_within_limit"
  end

  create_table "check_ins", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "mood"
    t.text "note", default: "", null: false
    t.text "matters_most", default: "", null: false
    t.datetime "agenda_ready_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_check_ins_on_user_id"
    t.check_constraint "char_length(note) <= 2000 AND char_length(matters_most) <= 2000", name: "check_ins_text_is_within_limit"
    t.check_constraint "mood IS NULL OR (mood::text = ANY (ARRAY['calm'::character varying::text, 'okay'::character varying::text, 'low'::character varying::text, 'anxious'::character varying::text, 'energized'::character varying::text]))", name: "check_ins_mood_is_supported"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "role", default: "member", null: false
    t.index "lower((email_address)::text)", name: "index_users_on_lower_email_address", unique: true
    t.check_constraint "role::text = ANY (ARRAY['member'::character varying, 'admin'::character varying]::text[])", name: "users_role_is_supported"
  end

  add_foreign_key "agenda_items", "check_ins", on_delete: :cascade
  add_foreign_key "check_ins", "users", on_delete: :cascade
end
