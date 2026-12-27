require "rails_helper"

# トップページのテスト
RSpec.describe "StaticPages", type: :request do
  describe "GET /" do
    it "トップページが表示される" do
      # トップページを開く
      get root_path

      # 正しく表示された（ステータス200）ことを確認
      expect(response).to have_http_status(:ok)
    end
  end
end
