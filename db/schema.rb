ActiveRecord::Schema.define(version: 2025_11_12_000000) do
  create_table "tenant_configs", force: :cascade do |t|
    t.string "name", null: false
    t.string "api_key", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["api_key"], name: "index_tenant_configs_on_api_key", unique: true
  end
end
