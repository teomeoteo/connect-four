# frozen_string_literal: true

require_relative '../lib/player'

RSpec.describe Player do
  subject(:player) { Player.new('Teo', "\u{1F534}") }

  describe '#name' do
    context 'if name is Teo' do
      it 'returns Teo' do
        expect(player.name).to eq('Teo')
      end
    end
  end

  describe '#piece' do
    context 'if piece is a red circle' do
      it 'returns a red circle' do
        expect(player.piece).to eq("\u{1F534}")
      end
    end
  end
end
