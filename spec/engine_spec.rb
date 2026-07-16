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
        }.from([]).to(["\u{1F7E1}"])
      end
    end
  end

  describe '#swap_players' do
    it 'changes the current player' do
      expect { engine.swap_players }.to(change(engine, :current_player))
    end
  end
end
