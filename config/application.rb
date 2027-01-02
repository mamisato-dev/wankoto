require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module App
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.2

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    # 画面の言葉を日本語にする
    config.i18n.default_locale = :ja
    # 時間を日本時間にする（記録の時間を正しく表示するため）
    config.time_zone = "Tokyo"
    # 週の始まりを日曜日にする（カレンダーの並びに使用）
    config.beginning_of_week = :sunday


    # rails g で作るテストを、RSpec と FactoryBot に合わせる
    config.generators do |g|
      g.test_framework :rspec,
        view_specs: false,    # 画面のテストは作らない
        helper_specs: false,   # ヘルパーのテストは作らない
        routing_specs: false   # ルーティングのテストは作らない
      g.fixture_replacement :factory_bot, dir: "spec/factories" # テストデータは spec/factories に作る
    end
  end
end
