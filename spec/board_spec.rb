# frozen_string_literal: true

require_relative '../lib/board'

RSpec.describe Board do
  subject(:board) { Board.new(Column.new) }

  describe '#columns' do
    it 'returns an array' do
      expect(board.columns).to be_an(Array)
    end

    it 'returns the array of columns' do
      expect(board.columns).to all(be_a(Column))
    end

    it 'has a length of 7' do
      expect(board.columns.length).to eq(7)
    end
  end
end
