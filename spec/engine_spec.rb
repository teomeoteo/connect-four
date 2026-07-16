require_relative '../lib/engine'

RSpec.describe Engine do
  subject(:engine) { described_class.new }

  it 'initializes with a valid board object' do
    expect(subject.board).to be_a(Board)
  end

  it 'initializes with a valid WinChecker object' do
    expect(subject.checker).to be_a(WinChecker)
  end

  describe '#play_move' do
    it 'drops a piece into hole 2' do
      hole = 2
      expect(engine.play_move(hole)).to be true
    end

    it 'initializes current_player to color_one (red) by default' do
      expect(engine.current_player).to eq(engine.color_one)
    end

    context 'when player one makes a move' do
      it 'drops the color_one (red) into the hole' do
        expect { engine.play_move(2) }.to change {
          engine.board.select_column(2).holes.compact
        }.from([]).to(["\u{1F534}"])
      end
    end

    context 'when the player is swapped to yellow' do
      it 'makes a move with the yellow player' do
        engine.swap_players
        expect { engine.play_move(2) }.to change {
          engine.board.select_column(2).holes.compact
        }.from([]).to(["#{engine.current_player}"])
      end
    end
  end

  describe '#swap_players' do
    it 'changes the current player' do
      expect { engine.swap_players }.to(change(engine, :current_player))
    end
  end

  describe '#check_win?' do
    it 'tells WinChecker to check if the move was winning' do
      move = 2
      engine.play_move(move)
      # column_index = engine.board.columns.index(engine.board.select_column(move))
      # piece_index = engine.board.select_column(move).holes.index { |el| el }
      point = engine.pointify(move)
      expect(engine.checker).to receive(:winning_move?).with(point).and_return(false)
      engine.check_win?(move)
    end

    context 'when the last move was winning' do
      it 'returns true' do
        move = 2
        3.times { engine.play_move(move) }
        point = engine.pointify(move)
        expect(engine.checker).to receive(:winning_move?).with(point).and_return(true)
        engine.check_win?(move)
      end
    end
  end

  describe '#pointify' do
    it 'turns the last move into a valid point for WinChecker' do
      engine.play_move(2)
      expect(engine.pointify(2)).to eq(Point.new(1, 5))
    end
  end

  describe 'tie?' do
    it 'returns true if the board is filled and no player won' do
      force_tie_moves = [1, 3, 2, 4, 5, 7, 6]
      6.times do
        force_tie_moves.each { |move| engine.play_move(move) }
      end
      expect(engine).to be_tie
    end
  end
end
