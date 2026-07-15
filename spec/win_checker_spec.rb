# frozen_string_literal: true

require_relative '../lib/win_checker'

RSpec.describe WinChecker do
  subject(:checker) { described_class.new(board) }

  let(:board) { Board.new }

  describe '#winning_move?' do
    it 'returns true if the last move was a winning move' do
      4.times { board.select_column(3).drop('red') }
      expect(checker).to be_winning_move(Point.new(2, 2))
    end
  end

  describe '#get_combinations' do
    it 'returns the possible 4 winning combinations' do
      expect(checker.get_combinations(Point.new).length).to eq(4)
    end

    context 'when checking a board that has the 3rd row won' do
      it 'finds successfully gets the vertical line pattern' do
        4.times { board.select_column(3).drop('red') }
        # p board.to_matrix
        combinations = checker.get_combinations(Point.new(2, 2))[1].compact
        expect(combinations).to eq(%w[red red red red])
      end
    end

    context 'when checking a board that has a diagonal won' do
      it 'finds successfully gets the diagonal line pattern' do
        board.select_column(1).drop('red')
        board.select_column(2).drop('yellow')
        board.select_column(2).drop('red')
        board.select_column(3).drop('yellow')
        board.select_column(3).drop('yellow')
        board.select_column(3).drop('red')
        board.select_column(4).drop('yellow')
        board.select_column(4).drop('yellow')
        board.select_column(4).drop('yellow')
        board.select_column(4).drop('red')
        # p board.to_matrix
        combinations = checker.get_combinations(Point.new(3, 2))[3].compact
        expect(combinations).to eq(%w[red red red red])
      end
    end
  end
end
