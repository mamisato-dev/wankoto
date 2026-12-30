class UsersController < ApplicationController
  # ユーザー登録は、ログインしていなくてもできる
  skip_before_action :require_login, only: %i[new create]

  # 登録画面を表示する
  def new
    # 空っぽの User を用意して、画面のフォームに渡す
    @user = User.new
  end

  # 登録ボタンを押した時に動く
  def create
    # 画面で入力された内容で User を作る
    @user = User.new(user_params)

    if @user.save
      # 登録できたら、そのままログインした状態にする
      auto_login(@user)
      # わんこ登録の画面は #14 で作るので、今はトップページに戻す
      redirect_to root_path, notice: t(".success")
    else
      # 登録できなかったら、エラーを表示して、入力画面をもう一度出す
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  private

  # 画面から受け取ってよい項目だけを決める
  def user_params
    params.require(:user).permit(:nickname, :email, :password, :password_confirmation)
  end
end
