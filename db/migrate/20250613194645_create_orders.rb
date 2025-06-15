class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.bigint :project_id, null: false
      t.references :video_type, null: false, foreign_key: true
      t.timestamps
    end

    add_foreign_key :orders, :projects, column: :project_id
  end
end
