class CreateOrganizations < ActiveRecord::Migration[8.1]
  def change
    create_table :organizations do |t|
      t.string :name
      t.string :slug
      t.integer :owner_id
      t.string :plan

      t.timestamps
    end
  end
end
