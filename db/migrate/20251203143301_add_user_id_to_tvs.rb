class AddUserIdToTvs < ActiveRecord::Migration[7.2]
  def change
    add_column :tvs, :user_id, :integer
  end
end
