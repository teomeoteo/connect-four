# frozen_string_literal: true

require_relative '../lib/column'

RSpec.describe Column do
  subject(:column) { described_class.new }

  describe '#holes' do
    it 'initializes with 6 empty slots' do
      expect(column.holes).to eq([nil, nil, nil, nil, nil, nil])
    end
  end

  describe '#drop' do
    it 'returns true if a piece was dropped in successfully' do
      expect(column.drop('red')).to be(true)
    end

    it 'places the piece in the lowest available slot' do
      column.drop('red')
      expect(column.holes).to eq([nil, nil, nil, nil, nil, 'red'])
    end

    it 'places 2 pieces on top of each other' do
      column.drop('red')
      column.drop('red')
      expect(column.holes).to eq([nil, nil, nil, nil, 'red', 'red'])
    end

    context 'when the column is filled' do
      before do
        6.times { column.drop('red') }
      end

      it 'returns false' do
        expect(column.drop('red')).to be(false)
      end

      it 'does not add another piece' do
        column.drop('yellow')
        expect(column.holes).to eq(%w[red red red red red red])
      end
    end
  end
end
