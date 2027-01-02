class CreateFoodRecords < ActiveRecord::Migration[7.2]
  def change
    create_table :food_records do |t|
      t.references :user, null: false, foreign_key: true      # 記録した人
      t.references :dog, null: false, foreign_key: true       # 記録のわんこ
      t.references :food, null: false, foreign_key: true      # 食べたフード
      t.datetime :recorded_at, null: false                    # 記録した日時
      t.decimal :amount, precision: 6, scale: 1, null: false  # ご飯の量（g）。小数点1桁まで入力可
      t.decimal :leftover_amount, precision: 6, scale: 1, null: false, default: 0  # 残した量（g）。デフォルトは0
      t.text :memo                                            # メモ

      t.timestamps
    end
  end
end
