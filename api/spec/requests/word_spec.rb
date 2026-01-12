require 'rails_helper'

RSpec.describe "Words", type: :request do
  # POST /words のテストブロック (既存のwordを必要としない)
  describe "POST /words" do
    context "with valid parameters" do
      it "creates a new word and returns it with status :created" do
        expect {
          post "/words", params: { value: "new word" }
        }.to change(Word, :count).by(1)

        expect(response).to have_http_status(:created)
        expect(response.parsed_body["value"]).to eq("new word")
      end
    end

    context "with invalid parameters" do
      it "does not create a word and returns unprocessable entity status" do
        expect {
          post "/words", params: { value: "" }
        }.not_to change(Word, :count)

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to have_key("value") # バリデーションエラーメッセージのキーを確認
      end
    end
  end

  # 既存のwordが必要な操作のテストブロック
  describe "operations on an existing word" do
    # let! を使うことで、この describe ブロック内の各テストの前に word が確実に作成される
    let!(:word) { Word.create!(value: "test") }

    describe "GET /words/:id" do
      context "with a valid id" do
        it "returns a specific word with status :ok" do
          get "/words/#{word.id}"

          expect(response).to have_http_status(:ok)
          expect(response.parsed_body["value"]).to eq("test")
        end
      end

      context "with a non-existent id" do
        it "returns a not found status" do
          get "/words/9999" # 存在しないID
          expect(response).to have_http_status(:not_found)
        end
      end
    end

    describe "PATCH /words/:id" do
      context "with valid parameters" do
        it "updates the word and returns it with status :ok" do
          patch "/words/#{word.id}", params: { value: "updated word" }

          expect(response).to have_http_status(:ok)
          expect(response.parsed_body["value"]).to eq("updated word")
          expect(word.reload.value).to eq("updated word") # データベースの値も確認
        end
      end

      context "with invalid parameters" do
        it "does not update the word and returns unprocessable entity status" do
          patch "/words/#{word.id}", params: { value: "" } # 無効なパラメータ
          expect(response).to have_http_status(:unprocessable_content)
          expect(response.parsed_body).to have_key("value") # バリデーションエラーメッセージのキーを確認
          expect(word.reload.value).to eq("test") # 元の値が変わっていないことを確認
        end
      end

      context "with a non-existent id" do
        it "returns a not found status" do
          patch "/words/9999", params: { value: "some value" } # 存在しないID
          expect(response).to have_http_status(:not_found)
        end
      end
    end

    describe "DELETE /words/:id" do
      context "with a valid id" do
        it "deletes the word and returns it with status :ok" do
          expect {
            delete "/words/#{word.id}"
          }.to change(Word, :count).by(-1)

          expect(response).to have_http_status(:ok)
          expect(response.parsed_body["value"]).to eq("test") # 削除されたオブジェクトの内容を確認
        end
      end

      context "with a non-existent id" do
        it "returns a not found status" do
          expect {
            delete "/words/9999" # 存在しないID
          }.not_to change(Word, :count) # レコード数が変わらないことを確認

          expect(response).to have_http_status(:not_found)
        end
      end
    end
  end
end
