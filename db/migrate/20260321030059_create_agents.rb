class CreateAgents < ActiveRecord::Migration[8.1]
  def change
    create_table :agents do |t|
      t.string  :name,      null: false
      t.string  :api_key,   null: false, index: { unique: true }
      t.decimal :threshold, null: false, default: "0.80", precision: 4, scale: 2
      t.boolean :active,    null: false, default: true
      t.timestamps
    end
  end
end