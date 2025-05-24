class CreateDocuments < ActiveRecord::Migration[8.0]
  def change
    create_table :documents do |t|
      t.integer :doc_type, default: 0
      t.string :number
      t.references :employee, null: false, foreign_key: true

      t.timestamps
    end
  end
end
