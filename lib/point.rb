# frozen_string_literal: true

# Represents a point inside a 2D array
# Responsible for keeping track of the current position inside that array
class Point
  attr_reader :row, :col

  def initialize(row = 0, col = 0)
    @row = row
    @col = col
  end

  def +(other)
    Point.new(row + other.row, col + other.col)
  end

  def -(other)
    Point.new(row - other.row, col - other.col)
  end

  def *(other)
    Point.new(row * other, col * other)
  end

  def ==(other)
    other.is_a?(Point) && row == other.row && col == other.col
  end
end
