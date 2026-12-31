class InvitationsController < ApplicationController
  # 発行画面：どのわんこへの招待かを確かめる
  def new
    @dog = current_user.dogs.find(params[:dog_id])
  end

  # 発行ボタンを押した時に動く
  def create
    @dog = current_user.dogs.find(params[:dog_id])
    # 招待した人（current_user）と、わんこを入れて招待コードを作る
    @invitation = @dog.invitations.build(user: current_user)

    if @invitation.save
      redirect_to invitation_path(@invitation), notice: t(".success")
    else
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  # 発行した招待コードを表示する
  def show
    # 自分が発行した招待コードだけ見られるようにする
    @invitation = current_user.invitations.find(params[:id])
  end
end
