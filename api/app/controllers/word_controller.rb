class WordController < ApplicationController
  def index
    word = Word.find(params[:id])
    render json: word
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

  def delete
    word = Word.find(params[:id])
    return render status: success if word.nil?
    if word.destroy
      render json: word
    else
      render status: unprocessable_entity
    end
  end
end
