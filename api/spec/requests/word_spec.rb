require 'rails_helper'

RSpec.describe "Words", type: :request do
  describe "POST /words" do
    it "create word" do
      post "/words", params: { value: "create word test" }

      expect(response).to have_http_status(:success)
      expect(response.parsed_body[:value]).to eq("create word test")
    end
  end

  describe "GET /words/:id" do
    before do
      word = Word.new(value: "test")
      word.save
    end

    it "get word" do
      get "/words/1"
      expect(response).to have_http_status(:success)
      expect(response.parsed_body[:value]).to eq("test")
    end
  end

  describe "DELETE /words/:id" do
    let(:word) { Word.create(value: "delete word") }

    it "delete word" do
      delete "/words/#{word.id}"

      expect(response).to have_http_status(:success)
      expect(response.parsed_body[:value]).to eq("delete word")
    end
  end
end
