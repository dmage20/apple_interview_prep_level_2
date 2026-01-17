class CreateDepartments < ActiveRecord::Migration[8.1]
  def change
    create_table :departments do |t|
      t.string :name
      t.references :company, null: false, foreign_key: true
      t.decimal :budget

      t.timestamps
    end
  end
end
