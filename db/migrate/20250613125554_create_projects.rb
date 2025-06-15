class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :raw_footage_link
      t.integer :status
      t.references :client, null: false, foreign_key: { to_table: :users }
      t.references :project_manager, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
