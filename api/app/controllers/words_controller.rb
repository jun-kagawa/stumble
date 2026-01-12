class WordsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable_entity
  before_action :set_word, only: [:show, :update, :destroy]

  def show
    render json: @word
  end

  def create
    word = Word.create!(value: params[:value])
    render json: word, status: :created
  end

  def update
    @word.update!(value: params[:value])
    render json: @word
  end

  def destroy
    if @word.destroy
      render json: @word
    else
      render status: :unprocessable_content
    end
  end

  private

  def set_word
    @word = Word.find(params[:id])
  end

  def record_not_found
    render json: { error: "Word not found" }, status: :not_found
  end

  def render_unprocessable_entity(exception)
    render json: exception.record.errors, status: :unprocessable_content
  end
end
