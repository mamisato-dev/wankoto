Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  root "static_pages#top"
  # ユーザー登録（画面を開く new と、登録する create だけ使う）
  resources :users, only: %i[new create]

  # ログイン・ログアウト
  get "login", to: "user_sessions#new"          # ログイン画面を開く
  post "login", to: "user_sessions#create"      # ログインする
  delete "logout", to: "user_sessions#destroy"  # ログアウトする

  # わんこ登録とそのわんこへの招待コードの発行
  resources :dogs, only: %i[new create] do
    resources :invitations, only: %i[new create]
    # 体重の記録（一覧・入力画面・保存）
    resources :weight_records, only: %i[index new create]
    # トイレの記録（一覧・入力画面・保存）
    resources :toilet_records, only: %i[index new create]
    # 散歩の記録（一覧・入力画面・保存）
    resources :walk_records, only: %i[index new create]
    # ご飯の記録（一覧・入力画面・保存）
    resources :food_records, only: %i[index new create]
  end

  # 発行した招待コードを表示する
  resources :invitations, only: %i[show]

  # 招待コードを入力して、家族に参加する
  resource :join, only: %i[new create]

  # ホーム（今日の記録をまとめてみる画面）
  resource :home, only: %i[show]

  # カレンダー（今のわんこの1か月の記録）
  resource :calendar, only: %i[show]
end
