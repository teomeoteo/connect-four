# frozen_string_literal: true

require_relative '../lib/win_checker'

RSpec.describe WinChecker do
  subject(:checker) { described_class.new(board) }

  let(:board) { Board.new }

  describe '#winning_move?' do
    it 'returns true if the last move was a winning move' do
      expect(checker).to be_winning_move
    end
  end

  describe '#winning_combinations' do
    it 'returns an array with 8 sub-arrays' do
      expect(checker.winning_combinations.length).to eq(8)
    end
  end
end
