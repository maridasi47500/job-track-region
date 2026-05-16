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

ActiveRecord::Schema[8.0].define(version: 2026_05_16_015118) do
  create_table "data_types", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "entreprises", force: :cascade do |t|
    t.string "name"
    t.integer "ville_id", null: false
    t.integer "sector_id", null: false
    t.string "website"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sector_id"], name: "index_entreprises_on_sector_id"
    t.index ["ville_id"], name: "index_entreprises_on_ville_id"
  end

  create_table "ignore_offers", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "region_id", null: false
    t.boolean "ignore"
    t.date "start_date"
    t.date "end_date"
    t.string "reason"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["region_id"], name: "index_ignore_offers_on_region_id"
    t.index ["user_id"], name: "index_ignore_offers_on_user_id"
  end

  create_table "job_board_urls", force: :cascade do |t|
    t.integer "region_id", null: false
    t.string "link"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["region_id"], name: "index_job_board_urls_on_region_id"
    t.index ["user_id"], name: "index_job_board_urls_on_user_id"
  end

  create_table "joboffers", force: :cascade do |t|
    t.integer "periode_id", null: false
    t.integer "metier_id", null: false
    t.integer "sector_id", null: false
    t.integer "ville_id", null: false
    t.string "title"
    t.text "description"
    t.integer "salary_min"
    t.integer "salary_max"
    t.string "contract_type"
    t.string "keywords"
    t.string "source_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "entreprise_id", null: false
    t.index ["entreprise_id"], name: "index_joboffers_on_entreprise_id"
    t.index ["metier_id"], name: "index_joboffers_on_metier_id"
    t.index ["periode_id"], name: "index_joboffers_on_periode_id"
    t.index ["sector_id"], name: "index_joboffers_on_sector_id"
    t.index ["ville_id"], name: "index_joboffers_on_ville_id"
  end

  create_table "liaisonoffrecvs", force: :cascade do |t|
    t.integer "joboffer_id", null: false
    t.integer "resume_id", null: false
    t.string "status"
    t.boolean "requires_calendar_change"
    t.datetime "applied_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["joboffer_id"], name: "index_liaisonoffrecvs_on_joboffer_id"
    t.index ["resume_id"], name: "index_liaisonoffrecvs_on_resume_id"
  end

  create_table "liaisonregionsvilles", force: :cascade do |t|
    t.integer "region_id", null: false
    t.integer "ville_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["region_id"], name: "index_liaisonregionsvilles_on_region_id"
    t.index ["ville_id"], name: "index_liaisonregionsvilles_on_ville_id"
  end

  create_table "metiers", force: :cascade do |t|
    t.integer "sector_id", null: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sector_id"], name: "index_metiers_on_sector_id"
  end

  create_table "modified_data", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "profile"
    t.integer "data_type_id", null: false
    t.string "valeur"
    t.datetime "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["data_type_id"], name: "index_modified_data_on_data_type_id"
    t.index ["user_id"], name: "index_modified_data_on_user_id"
  end

  create_table "periodes", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "region_id", null: false
    t.string "name"
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["region_id"], name: "index_periodes_on_region_id"
    t.index ["user_id"], name: "index_periodes_on_user_id"
  end

  create_table "regions", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "resumes", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "region_id", null: false
    t.string "title"
    t.string "target_job_name"
    t.integer "target_salary"
    t.text "keywords"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["region_id"], name: "index_resumes_on_region_id"
    t.index ["user_id"], name: "index_resumes_on_user_id"
  end

  create_table "sectors", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stays", force: :cascade do |t|
    t.integer "periode_id", null: false
    t.date "start_date"
    t.date "end_date"
    t.string "location"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["periode_id"], name: "index_stays_on_periode_id"
    t.index ["user_id"], name: "index_stays_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "phone"
    t.string "country_id"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "villes", force: :cascade do |t|
    t.string "name"
    t.string "postal_code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "entreprises", "sectors"
  add_foreign_key "entreprises", "villes"
  add_foreign_key "ignore_offers", "regions"
  add_foreign_key "ignore_offers", "users"
  add_foreign_key "job_board_urls", "regions"
  add_foreign_key "job_board_urls", "users"
  add_foreign_key "joboffers", "entreprises"
  add_foreign_key "joboffers", "metiers"
  add_foreign_key "joboffers", "periodes"
  add_foreign_key "joboffers", "sectors"
  add_foreign_key "joboffers", "villes"
  add_foreign_key "liaisonoffrecvs", "joboffers"
  add_foreign_key "liaisonoffrecvs", "resumes"
  add_foreign_key "liaisonregionsvilles", "regions"
  add_foreign_key "liaisonregionsvilles", "villes"
  add_foreign_key "metiers", "sectors"
  add_foreign_key "modified_data", "data_types"
  add_foreign_key "modified_data", "users"
  add_foreign_key "periodes", "regions"
  add_foreign_key "periodes", "users"
  add_foreign_key "resumes", "regions"
  add_foreign_key "resumes", "users"
  add_foreign_key "stays", "periodes"
  add_foreign_key "stays", "users"
end
