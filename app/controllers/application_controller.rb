class ApplicationController < ActionController::Base
  # 基本的に、全部のページでログインを求める
  before_action :require_login

  private

  # ログインしていない人が、ログインが必要なページを開いた時
  def not_authenticated
    redirect_to login_path, alert: t("defaults.require_login")
  end
end
