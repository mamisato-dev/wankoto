class UserSessionsController < ApplicationController
  # ログイン画面とログインは、ログインしていなくてもできる
  skip_before_action :require_login, only: %i[new create]

  # ログイン画面を表示する
  def new
  end

  # ログインボタンを押した時に動く
  def create
    # 入力されたメールアドレスとパスワードでログインを試す
    # 合っていれば User が、違っていれば nil が入る
    @user = login(params[:email], params[:password])

    if @user
      # ログインできたら、トップページに戻す（ホームは #23 で作成）
      redirect_to root_path, notice: t(".success")
    else
      # ログインできなかったら、ログイン画面をもう一度出す
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  # ログアウトボタンを押した時に動く
  def destroy
    # ログインしている状態を消す
    logout
    redirect_to root_path, notice: t(".success"), status: :see_other
  end
end
