class StaticPagesController < ApplicationController
  # トップページは、ログインしていなくても見られる
  skip_before_action :require_login
  def top
  end
end
