class CreateDogs < ActiveRecord::Migration[7.2]
  def change
    create_table :dogs do |t|
      t.string :name, null: false   # 名前は必須
      t.date :birthday
      t.integer :sex                # 性別（0:男の子、1:女の子、空もOK）
      t.string :breed

      t.timestamps
    end
  end
end
