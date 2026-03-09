class CreateIssues < ActiveRecord::Migration[8.1]
  def change
    create_table :issues do |t|
      t.references :project, null: false, foreign_key: true
      t.integer :reporter_id
      t.integer :assignee_id
      t.string :title
      t.text :description
      t.string :status
      t.string :priority
      t.string :issue_type
      t.integer :position
      t.date :due_date

      t.timestamps
    end
  end
end
