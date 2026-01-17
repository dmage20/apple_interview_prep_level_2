class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name
      t.text :description
      t.references :department, null: false, foreign_key: true
      t.decimal :budget
      t.string :status
      t.date :deadline

      t.timestamps
    end
  end
end
