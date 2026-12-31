class JoinsController < ApplicationController
  # 招待コードの入力画面を表示する
  def new
  end

  # 参加ボタンを押した時に動く
  def create
    # 入力されたコードの前後の空白を消して、大文字に揃える
    @invite_code = params[:invite_code].to_s.strip.upcase
    invitation = Invitation.find_by(invite_code: @invite_code)

    # 使えないコードなら、理由ごとにメッセージを出して止める
    if invitation.nil?
      return render_error(t(".not_found"))
    elsif invitation.used?
      return render_error(t(".used"))
    elsif invitation.expired?
      return render_error(t(".expired"))
    elsif invitation.dog.users.exists?(current_user.id)
      return render_error(t(".already_member", name: invitation.dog.name))
    end

    # 家族に追加して、コードを使用済みにする
    invitation.accept!(current_user)
    redirect_to root_path, notice: t(".success", name: invitation.dog.name)
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique
    # 同時に同じコードが使われた時など、保存に失敗した時
    render_error(t(".failure"))
  end

  private

  # エラーメッセージを出して、入力画面をもう一度表示する
  def render_error(message)
    flash.now[:alert] = message
    render :new, status: :unprocessable_content
  end
end
