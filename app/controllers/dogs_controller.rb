class DogsController < ApplicationController
  # MVP では1人1匹なので、わんこがいる人は、わんこ登録画面を開けないようにする
  before_action :redirect_if_dog_exists, only: %i[new create]

  # わんこ登録画面を表示する
  def new
    @dog = Dog.new
  end

  # 登録ボタンを押した時に動く
  def create
    @dog = Dog.new(dog_params)
    # ログインしている人を、わんこの家族として一緒に登録する
    @dog.dog_members.build(user: current_user)

    # わんこの家族のつながりを、まとめて保存する
    if @dog.save
      # ホーム画面は #23 で作成するため、今はトップページに戻す
      redirect_to root_path, notice: t(".success")
    else
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  private

  # わんこがいる人は、ホームに戻す
  def redirect_if_dog_exists
    redirect_to home_path if current_dog
  end

  def dog_params
    params.require(:dog).permit(:name, :birthday, :sex, :breed)
  end
end
