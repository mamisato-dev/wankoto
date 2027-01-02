class CreateFoods < ActiveRecord::Migration[7.2]
  def change
    create_table :foods do |t|
      t.references :dog, null: false, foreign_key: true # どのわんこのフードか
      t.string :name, null: false                       # フード名

      t.timestamps
    end
    # 同じわんこに、同じ名前のフードが重複しないようにする
    add_index :foods, %i[dog_id name], unique: true
  end
end
