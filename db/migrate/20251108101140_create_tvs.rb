class CreateTvs < ActiveRecord::Migration[7.2]
  def change
    create_table :tvs do |t|
      t.string :title
      t.string :time
      t.string :line
      t.text :add

      t.timestamps
    end
  end
end
