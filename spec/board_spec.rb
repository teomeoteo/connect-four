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
    let(:matrix) { board.to_matrix }

    it 'returns an array' do
      expect(board.to_matrix).to be_an(Array)
    end

    context 'when making a matrix from an empty board' do
      it 'returns an array of arrays where each sub-array contains 6 nil elements' do
        matrix = board.to_matrix
        expect(matrix).to all(match_array(Array.new(6, nil)))
      end
    end

    context "when making a matrix from a board where the first column is filled with 'red'" do
      it "returns an array of arrays where the first sub-array has 6 elements which are 'red'" do
        6.times { board.select_column(1).drop('red') }
        expect(matrix[0]).to all(eq('red'))
      end
    end
  end
end
