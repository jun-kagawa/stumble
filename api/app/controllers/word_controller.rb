class WordController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :logging
  before_action :set_word, only: [:index, :update, :delete]

  def index
    render json: @word
  end

  def create
    value = params[:value]
    word = Word.new(value: value)
    if word.save
      render json: word
    else
      render status: unprocessable_entity
    end
  end

  def update
    value = params[:value]
    @word.value = value

    if @word.save
      render json: @word
    else
      render status: unprocessable_entity
    end
  end

  def delete
    if @word.destroy
      render json: @word
    else
      render status: unprocessable_entity
    end
  end

  private
    def logging(exception)
      p "test"
      raise exception
    end

    def set_word
      @word = Word.find(params[:id])
    end
end
