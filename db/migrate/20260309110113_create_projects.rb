class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name
      t.string :slug
      t.text :description
      t.string :status

      t.timestamps
    end
  end
end
