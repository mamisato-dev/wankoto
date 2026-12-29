require 'rails_helper'

RSpec.describe User, type: :model do
  describe "バリデーション" do
    # 1つ目：正しいデータなら保存できるか
    context "全部正しく入っている時" do
      it "保存できる" do
        # ファクトリーの設計図通りに User を作る（保存はまだ）
        user = build(:user)

        # その User が「ルールに合っている」ことを確かめる
        expect(user).to be_valid
      end
    end

    # 2つ目：ニックネームが空だと保存できない
    context "ニックネームが空の時" do
      it "保存できない" do
        # ニックネームを空のままで、それ以外はファクトリーの設計図通りに作成
        user = build(:user, nickname: "")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、ニックネームが空欄であることを指摘するものか確かめる
        expect(user.errors[:nickname]).to include("を入力してください")
      end
    end

    # 3つ目：ニックネームが21文字以上だと保存できない
    context "ニックネームが21文字以上の時" do
      it "保存できない" do
        # ニックネームを21文字で、それ以外はファクトリーの設計図通りに作成
        user = build(:user, nickname: "あ" * 21)

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、ニックネームの文字数超過であることを指摘するものか確かめる
        expect(user.errors[:nickname]).to include("は20文字以内で入力してください")
      end
    end

    # 4つ目：メールアドレスが空だと保存できない
    context "メールアドレスが空の時" do
      it "保存できない" do
        # メールアドレスを空のままで、それ以外はファクトリーの設計図通りに作成
        user = build(:user, email: "")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、ニックネームが空欄であることを指摘するものか確かめる
        expect(user.errors[:email]).to include("を入力してください")
      end
    end

    # 5つ目：メールアドレスが重複だと保存できない
    context "メールアドレスが重複の時" do
      it "保存できない" do
        # 既存のアカウントのメールアドレスと同一のメールアドレスを使用
        # 既存のアカウントとして保存
        create(:user, email: "test@test.com")
        # 同じメールアドレスで、1名アカウントを作成
        user = build(:user, email: "test@test.com")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、メールアドレス重複であることを指摘するものか確かめる
        expect(user.errors[:email]).to include("はすでに存在します")
      end
    end

    # 6つ目：メールアドレスの形以外は保存できない
    context "メールアドレスの形以外の時" do
      it "保存できない" do
        # メールアドレスは＠を含まない値、それ以外はファクトリーの設計図通りに作成
        user = build(:user, email: "testtest.com")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、メールアドレスの形式を指摘するものか確かめる
        expect(user.errors[:email]).to include("は不正な値です")
      end
    end

    # 7つ目：パスワードが7文字以下だと保存できない
    context "パスワードが7文字以下の時" do
      it "保存できない" do
        # パスワードを7文字で、それ以外はファクトリーの設計図通りに作成
        user = build(:user, password: "passwor", password_confirmation: "passwor")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、メールアドレスの形式を指摘するものか確かめる
        expect(user.errors[:password]).to include("は8文字以上で入力してください")
      end
    end

    # 8つ目：パスワードが空だと保存できない
    context "パスワードが空の時" do
      it "保存できない" do
        # パスワードを空のままで、それ以外はファクトリーの設計図通りに作成
        user = build(:user, password: "")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、メールアドレスの形式を指摘するものか確かめる
        expect(user.errors[:password]).to include("は8文字以上で入力してください")
      end
    end

    # 9つ目：パスワードが確認用と異なると保存できない
    context "パスワードが確認用と異なる時" do
      it "保存できない" do
        # パスワードと確認用で別の値をセット、それ以外はファクトリーの設計図通りに作成
        user = build(:user, password: "password", password_confirmation: "passworddd")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、メールアドレスの形式を指摘するものか確かめる
        expect(user.errors[:password_confirmation]).to include("とパスワードの入力が一致しません")
      end
    end

    # 10個目：パスワード（確認）が空だと保存できない
    context "パスワード（確認）が空の時" do
      it "保存できない" do
        # パスワード（確認）を空のままで、それ以外はファクトリーの設計図通りに作成
        user = build(:user, password_confirmation: "")

        # 作成した User が「ルールに合っていない」ことを確かめる
        expect(user).to be_invalid
        # エラーメッセージが、パスワード（確認）が空欄であることを指摘するものか確かめる
        expect(user.errors[:password_confirmation]).to include("を入力してください")
      end
    end
  end
end
