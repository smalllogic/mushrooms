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

ActiveRecord::Schema[8.1].define(version: 2026_05_29_021808) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "article_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf", default: false, null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_article_categories_on_parent_id"
    t.index ["slug"], name: "index_article_categories_on_slug"
  end

  create_table "articles", force: :cascade do |t|
    t.bigint "article_category_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.boolean "featured"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.text "summary"
    t.string "tags"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["article_category_id"], name: "index_articles_on_article_category_id"
    t.index ["slug"], name: "index_articles_on_slug", unique: true
  end

  create_table "charity_education_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_charity_education_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_charity_education_categories_on_parent_id"
    t.index ["slug"], name: "index_charity_education_categories_on_slug"
  end

  create_table "charity_educations", force: :cascade do |t|
    t.bigint "charity_education_category_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.text "summary"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["charity_education_category_id"], name: "index_charity_educations_on_charity_education_category_id"
    t.index ["slug"], name: "index_charity_educations_on_slug"
  end

  create_table "clinical_use_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_clinical_use_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_clinical_use_categories_on_parent_id"
    t.index ["slug"], name: "index_clinical_use_categories_on_slug"
  end

  create_table "clinical_uses", force: :cascade do |t|
    t.bigint "clinical_use_category_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.text "summary"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["clinical_use_category_id"], name: "index_clinical_uses_on_clinical_use_category_id"
    t.index ["slug"], name: "index_clinical_uses_on_slug"
  end

  create_table "mushroom_source_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_mushroom_source_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_mushroom_source_categories_on_parent_id"
    t.index ["slug"], name: "index_mushroom_source_categories_on_slug"
  end

  create_table "mushroom_sources", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.bigint "mushroom_source_category_id", null: false
    t.string "slug"
    t.text "summary"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["mushroom_source_category_id"], name: "index_mushroom_sources_on_mushroom_source_category_id"
    t.index ["slug"], name: "index_mushroom_sources_on_slug"
  end

  create_table "processing_industries", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.bigint "processing_industry_category_id", null: false
    t.string "slug"
    t.text "summary"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["processing_industry_category_id"], name: "index_processing_industries_on_processing_industry_category_id"
    t.index ["slug"], name: "index_processing_industries_on_slug"
  end

  create_table "processing_industry_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_processing_industry_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_processing_industry_categories_on_parent_id"
    t.index ["slug"], name: "index_processing_industry_categories_on_slug"
  end

  create_table "species", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.bigint "species_category_id", null: false
    t.text "summary"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_species_on_slug"
    t.index ["species_category_id"], name: "index_species_on_species_category_id"
  end

  create_table "species_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_species_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_species_categories_on_parent_id"
    t.index ["slug"], name: "index_species_categories_on_slug"
  end

  create_table "subscribers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_subscribers_on_email", unique: true
  end

  create_table "testing_qualities", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.text "summary"
    t.bigint "testing_quality_category_id", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_testing_qualities_on_slug"
    t.index ["testing_quality_category_id"], name: "index_testing_qualities_on_testing_quality_category_id"
  end

  create_table "testing_quality_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_testing_quality_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_testing_quality_categories_on_parent_id"
    t.index ["slug"], name: "index_testing_quality_categories_on_slug"
  end

  create_table "traditional_use_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_leaf"
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "name"
    t.integer "parent_id"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["is_leaf"], name: "index_traditional_use_categories_on_is_leaf"
    t.index ["parent_id"], name: "index_traditional_use_categories_on_parent_id"
    t.index ["slug"], name: "index_traditional_use_categories_on_slug"
  end

  create_table "traditional_uses", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.text "summary"
    t.string "title"
    t.bigint "traditional_use_category_id", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_traditional_uses_on_slug"
    t.index ["traditional_use_category_id"], name: "index_traditional_uses_on_traditional_use_category_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "articles", "article_categories"
  add_foreign_key "charity_educations", "charity_education_categories"
  add_foreign_key "clinical_uses", "clinical_use_categories"
  add_foreign_key "mushroom_sources", "mushroom_source_categories"
  add_foreign_key "processing_industries", "processing_industry_categories"
  add_foreign_key "species", "species_categories"
  add_foreign_key "testing_qualities", "testing_quality_categories"
  add_foreign_key "traditional_uses", "traditional_use_categories"
end
