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

  describe '#select_column' do
    context 'when selecting column 1' do
      it 'returns column 1' do
        expect(board.select_column(1)).to eq(board.columns[1])
      end
    end
  end

  describe '#to_matrix' do
    it 'returns an array' do
      expect(board.to_matrix).to be_an(Array)
    end

    context 'when making a matrix from an empty board' do
      it 'returns an array of arrays where each sub-array contains 6 nil elements' do
        matrix = board.to_matrix
      end
    end
  end
end
