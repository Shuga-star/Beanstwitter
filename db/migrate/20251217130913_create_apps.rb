class CreateApps < ActiveRecord::Migration[7.2]
  def change
    create_table :apps do |t|
      t.string :title
      t.string :line
      t.text :add
      t.integer :user_id

      t.timestamps
    end
  end
end
