class FoodRecordsController < ApplicationController
  # どの画面でも、まず自分のわんこかを確かめる
  before_action :set_dog
  # 入力画面で、フード名の候補を出すために、このわんこのフード一覧を用意する
  before_action :set_foods, only: %i[new create]

  # ごはんの一覧（新しい順）
  def index
    @food_records = @dog.food_records.includes(:user, :food).order(recorded_at: :desc)
  end

  # 入力画面：記録日時に、今の日時（秒は0）を入れておく
  def new
    @food_record = @dog.food_records.build(recorded_at: Time.current.change(sec: 0))
  end

  # 保存ボタンを押した時に動く
  def create
    @food_record = @dog.food_records.build(food_record_params)
    # 記録した人は、保存ボタンを押した人（ブラウザにログインしているユーザー）にする
    @food_record.user = current_user

    if @food_record.save
      redirect_to dog_food_records_path(@dog), notice: t(".success")
    else
      flash.now[:alert] = t(".failure")
      render :new, status: :unprocessable_content
    end
  end

  private

  # 自分のわんこの中から探す（他の人のわんこは見つからない）
  def set_dog
    @dog = current_user.dogs.find(params[:dog_id])
  end

  # このわんこのフード一覧（名前の順）
  def set_foods
    @foods = @dog.foods.order(:name)
  end

  def food_record_params
    params.require(:food_record).permit(:recorded_at, :food_name, :amount, :leftover_amount, :memo)
  end
end
