class ToiletRecordsController < ApplicationController
  # どの画面でも、まず自分のわんこかを確かめる
  before_action :set_dog

  # トイレの一覧（新しい順）
  def index
    @toilet_records = @dog.toilet_records.includes(:user).order(recorded_at: :desc)
  end

  # 入力画面：記録日時に、今の日時（秒は0）を入れておく
  def new
    @toilet_record = @dog.toilet_records.build(recorded_at: Time.current.change(sec: 0))
  end

  # 保存ボタンを押した時に動く
  def create
    @toilet_record = @dog.toilet_records.build(toilet_record_params)
    # 記録した人は、保存ボタンを押した人（ブラウザにログインしているユーザー）にする
    @toilet_record.user = current_user

    if @toilet_record.save
      redirect_to dog_toilet_records_path(@dog), notice: t(".success")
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

  def toilet_record_params
    params.require(:toilet_record).permit(:recorded_at, :kind, :stool_condition, :memo)
  end
end
