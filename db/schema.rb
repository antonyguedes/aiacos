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

ActiveRecord::Schema[8.1].define(version: 2026_03_21_043724) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "vector"

  create_table "agents", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "api_key", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.decimal "threshold", precision: 4, scale: 2, default: "0.8", null: false
    t.datetime "updated_at", null: false
    t.index ["api_key"], name: "index_agents_on_api_key", unique: true
  end

  create_table "audit_logs", force: :cascade do |t|
    t.text "action_text", null: false
    t.bigint "agent_id", null: false
    t.string "backend_used"
    t.datetime "created_at", null: false
    t.string "decision", null: false
    t.bigint "policy_id"
    t.text "reason"
    t.decimal "score", precision: 5, scale: 4
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_audit_logs_on_agent_id"
    t.index ["created_at"], name: "index_audit_logs_on_created_at"
    t.index ["decision"], name: "index_audit_logs_on_decision"
    t.index ["policy_id"], name: "index_audit_logs_on_policy_id"
  end

  create_table "policies", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "agent_id", null: false
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.vector "embedding", limit: 384
    t.string "policy_type", default: "semantic", null: false
    t.jsonb "rule_config", default: {}
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_policies_on_agent_id"
    t.index ["embedding"], name: "index_policies_on_embedding_cosine", opclass: :vector_cosine_ops, using: :ivfflat
  end

  add_foreign_key "audit_logs", "agents"
  add_foreign_key "audit_logs", "policies"
  add_foreign_key "policies", "agents"
end
