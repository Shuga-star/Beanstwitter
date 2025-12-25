class CreateLikes < ActiveRecord::Migration[7.2]
  def change
    create_table :likes do |t|
      t.references :likeable, polymorphic: true, null: false
         t.string :likable_type
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
