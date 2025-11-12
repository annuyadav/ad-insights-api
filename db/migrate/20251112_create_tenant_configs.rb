class CreateTenantConfigs < ActiveRecord::Migration[7.1]
  def change
    create_table :tenant_configs do |t|
      t.string :name, null: false
      t.string :api_key, null: false
      t.timestamps
    end
    add_index :tenant_configs, :api_key, unique: true
  end
end
