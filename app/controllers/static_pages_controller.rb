class StaticPagesController < ApplicationController
  # トップページは、ログインしていなくても見られる
  skip_before_action :require_login
  def top
    # ログインしている人は、ホームに移動する
    redirect_to home_path if logged_in?
  end
end
