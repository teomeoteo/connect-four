# frozen_string_literal: true

require_relative '../lib/win_checker'

RSpec.describe WinChecker do
  subject(:checker) { described_class.new(board) }

  let(:board) { Board.new }

  describe '#winning_move?' do
    context 'when there is a vertical win' do
      it 'returns true' do
        move = 1
        4.times { board.select_column(move).drop('red') }
        expect(checker).to be_winning_move
      end
    end
  end
end
