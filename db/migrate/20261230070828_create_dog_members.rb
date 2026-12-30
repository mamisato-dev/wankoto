class CreateDogMembers < ActiveRecord::Migration[7.2]
  def change
    create_table :dog_members do |t|
      t.references :user, null: false, foreign_key: true
      t.references :dog, null: false, foreign_key: true

      t.timestamps
    end
    # 同じ人が、同じわんこの家族に2回入らないようにする
    add_index :dog_members, %i[user_id dog_id], unique: true
  end
end
