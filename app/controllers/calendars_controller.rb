class CalendarsController < ApplicationController
  # わんこがいない人は、わんこ登録画面に移動させる
  before_action :require_dog

  def show
    # 表示する月（「前の月」などを押すと、URLに start_date が付く。なければ今日）
    start_date = params.fetch(:start_date, Date.current).to_date

    # カレンダーに並ぶ最初の日と最後の日（前後の月の日もふくむ）
    first_day = start_date.beginning_of_month.beginning_of_week
    last_day = start_date.end_of_month.end_of_week
    range = first_day.beginning_of_day..last_day.end_of_day

    # その期間の、4種類の記録をまとめる
    records = current_dog.weight_records.where(recorded_at: range) +
              current_dog.toilet_records.where(recorded_at: range) +
              current_dog.food_records.where(recorded_at: range) +
              current_dog.walk_records.where(started_at: range)

    # 日付ごとに分ける（例：{ 1月3日 => [記録, 記録], 1月4日 => [記録] }）
    @records_by_date = records.group_by { |record| (record.try(:recorded_at) || record.started_at).to_date }
  end
end
