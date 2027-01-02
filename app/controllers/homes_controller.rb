class HomesController < ApplicationController
  # わんこが登録されていなければ、わんこ登録画面に移動させる
  before_action :require_dog

  def show
    @dog = current_dog
    # 今日（0:00〜23:59）の範囲
    today = Time.current.all_day

    # 今日の記録(体重、トイレ、散歩、ごはん)を取ってくる
    @weight_records = @dog.weight_records.where(recorded_at: today).includes(:user)
    @toilet_records = @dog.toilet_records.where(recorded_at: today).includes(:user)
    @walk_records = @dog.walk_records.where(started_at: today).includes(:user)
    @food_records = @dog.food_records.where(recorded_at: today).includes(:user, :food)

    # 今日の記録をまとめて、時間の順（新しい順）に並べる
    # 散歩だけ recorded_at がないので、started_at を使う
    @records = (@weight_records + @toilet_records + @walk_records + @food_records)
                .sort_by { |record| record.try(:recorded_at) || record.started_at }
                .reverse
  end
end
