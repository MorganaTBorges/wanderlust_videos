class CreateVideoTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :video_types do |t|
      t.string :title
      t.float :price

      t.timestamps
    end
  end
end
