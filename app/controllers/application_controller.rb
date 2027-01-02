class ApplicationController < ActionController::Base
  # 基本的に、全部のページでログインを求める
  before_action :require_login
  # ビュー（画面）でも current_dog を使えるようにする
  helper_method :current_dog

  private

  # ログインしていない人が、ログインが必要なページを開いた時
  def not_authenticated
    redirect_to login_path, alert: t("defaults.require_login")
  end

  # 今のわんこ（MVP では、1人1匹のため最初のわんこ）
  def current_dog
    @current_dog ||= current_user.dogs.order(:id).first
  end

  # わんこが登録されていなければ、わんこ登録画面に移動させる
  def require_dog
    redirect_to new_dog_path unless current_dog
  end
end
