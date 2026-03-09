class CreateActivityLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :activity_logs do |t|
      t.string :trackable_type
      t.integer :trackable_id
      t.references :user, null: false, foreign_key: true
      t.string :action
      t.jsonb :metadata

      t.timestamps
    end
  end
end
