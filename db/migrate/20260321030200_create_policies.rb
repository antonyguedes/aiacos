class CreatePolicies < ActiveRecord::Migration[8.1]
  def change
    create_table :policies do |t|
      t.references :agent,       null: false, foreign_key: true
      t.text       :description, null: false
      t.vector     :embedding,   limit: ENV.fetch("EMBEDDING_DIMENSIONS", "384").to_i
      t.boolean    :active,      null: false, default: true
      t.timestamps
    end

    add_index :policies, :embedding,
              using: :ivfflat,
              opclass: :vector_cosine_ops,
              name: "index_policies_on_embedding_cosine"
  end
end