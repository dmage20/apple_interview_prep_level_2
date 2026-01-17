class CreateAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :assignments do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true
      t.string :role
      t.integer :hours_allocated
      t.boolean :active

      t.timestamps
    end
  end
end
