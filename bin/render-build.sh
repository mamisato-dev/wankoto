#!/usr/bin/env bash

# エラーが起きたら、そこで止める（失敗したまま公開しないようにする）
set -o errexit

# Gemfile に書いた部品（gem)を入れる
bundle install

# CSSやJavaScriptを、本番用にまとめる
bin/rails assets:precompile

# まとめた時に出た古いファイルを片付ける
bin/rails assets:clean

# データベースのテーブルを作る・更新する
bin/rails db:migrate