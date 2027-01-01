class WeightRecordsController < ApplicationController
  # どの画面でも、まず自分のわんこかを確かめる
  before_action :set_dog

  # 体重の一覧（新しい順）
  def index
    @weight_records = @dog.weight_records.includes(:user).order(recorded_at: :desc).to_a
  end

  # 入力画面：記録日時に今の日時（秒は0にする）を最初から入れておく
  def new
    @weight_record = @dog.weight_records.build(recorded_at: Time.current.change(sec: 0))
  end

  # 保存ボタンを押した時に動く
  def create
    @weight_record = @dog.weight_records.build(weight_record_params)
    # 記録した人は、保存ボタンを押した人（このブラウザでログインしているユーザー）にする
    @weight_record.user = current_user

    if @weight_record.save
      redirect_to dog_weight_records_path(@dog), notice: t(".success")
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

  def weight_record_params
    params.require(:weight_record).permit(:recorded_at, :weight)
  end
end
