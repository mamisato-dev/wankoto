class WalkRecordsController < ApplicationController
  # どの画面でも、まず自分のわんこかを確かめる
  before_action :set_dog

  # 散歩の一覧（新しい順）
  def index
    @walk_records = @dog.walk_records.includes(:user).order(started_at: :desc)
  end

  # 入力画面：出発時間に、今の日時（秒は0）を入れておく
  def new
    @walk_record = @dog.walk_records.build(started_at: Time.current.change(sec: 0))
  end

  # 保存ボタンを押した時に動く
  def create
    @walk_record = @dog.walk_records.build(walk_record_params)
    # 記録した人は、保存ボタンを押した人（ブラウザでログインしているユーザー）にする
    @walk_record.user = current_user

    if @walk_record.save
      redirect_to dog_walk_records_path(@dog), notice: t(".success")
    else
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  private

  # 自分のわんこの中から探す（他の人のわんこなら見つからない）
  def set_dog
    @dog = current_user.dogs.find(params[:dog_id])
  end

  def walk_record_params
    params.require(:walk_record).permit(:started_at, :ended_at, :memo)
  end
end
