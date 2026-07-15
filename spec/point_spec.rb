require_relative '../lib/point'

RSpec.describe Point do
  subject(:point) { described_class.new }

  describe '#==' do
    it 'returns true if 2 points have the same coordinates' do
      point_compare = Point.new(0, 0)
      expect(subject == point_compare).to be true
    end
  end

  describe '#+' do
    it 'updates the coordinates of the default (0, 0) point by (1, 2)' do
      direction = Point.new(1, 2)
      expect(subject + direction).to eq(Point.new(1, 2))
    end
  end
end
