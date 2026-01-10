require 'rails_helper'

RSpec.describe Word, type: :model do
  it 'create word' do
    word = Word.new(value: 'test')
    expect(word.value).to eq('test')
  end
end
