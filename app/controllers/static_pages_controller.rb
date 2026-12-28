class StaticPagesController < ApplicationController
  def top
    # 見た目の確認用（確認したら消す）
    flash.now[:notice] = "登録しました"
  end
end
