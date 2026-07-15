# frozen_string_literal: true

# Represents a point inside a 2D array
# Responsible for keeping track of the current position inside that array
class Point
  def initialize(row = 0, col = 0)
    @row = row
    @col = col
  end
end