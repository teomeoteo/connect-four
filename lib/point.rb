# frozen_string_literal: true

# Represents a point inside a 2D array
# Responsible for keeping track of the current position inside that array
class Point
  DIRECTIONS = { # from the perspective of the matrix rotated by 90 degrees where the 'top' is where the 'holes' are for the pieces
    up: Point.new(0, -1),
    down: Point.new(0, 1),
    left: Point.new(-1, 0),
    right: Point.new(1, 0)
  }
  attr_reader :row, :col

  def initialize(row = 0, col = 0)
    @row = row
    @col = col
  end

  def +(other)
    Point.new(row + other.row, col + other.col)
  end

  def ==(other)
    other.is_a?(Point) && row == other.row && col == other.col
  end
end
