class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.string :name
      t.date :dob
      t.decimal :salary, precision: 10, scale: 2
      t.decimal :discount, precision: 10, scale: 2

      t.timestamps
    end
  end
end
