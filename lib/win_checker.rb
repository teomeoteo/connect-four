# frozen_string_literal: true

require_relative 'board'
require_relative 'point'
# Represents the Win Condition Checker for the Connect Four Board
# Responsible for checking if a win condition is satisfied
class WinChecker
  DIRECTIONS = { # from the perspective of the matrix rotated by 90 degrees where the 'top' is where the 'holes' are for the pieces
    up: Point.new(0, -1),
    down: Point.new(0, 1),
    left: Point.new(-1, 0),
    right: Point.new(1, 0)
  }
  def initialize(board = Board.new, point = Point.new)
    @board = board
    @point = point
  end

  def winning_combinations(point_start)
    current_grid = board.to_matrix
    combinations = []
    Array.new(8)
  end

  def winning_move?
    true
  end

  private

  attr_reader :board
end
