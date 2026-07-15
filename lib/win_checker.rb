# frozen_string_literal: true

require_relative 'board'
require_relative 'point'
# Represents the Win Condition Checker for the Connect Four Board
# Responsible for checking if a win condition is satisfied
class WinChecker
  DIRECTIONS = [
    Point.new(1, 0),
    Point.new(0, 1),
    Point.new(1, 1),
    Point.new(-1, 1)
  ]
  def initialize(board = Board.new, point = Point.new)
    @board = board
    @point = point
  end

  def get_combinations(point)
    current_matrix = board.to_matrix
    DIRECTIONS.map do |direction|
      # container for the line
      line = []
      # first 3 steps back
      line_start = point - (direction * 3)
      current_point = line_start.dup
      line << safe_value(current_matrix, line_start) # store first value
      7.times do
        current_point += direction
        line << safe_value(current_matrix, current_point)
      end
      line
    end
  end

  def safe_value(matrix, point)
    if point.row.between?(0, 6) && point.col.between?(0, 5)
      matrix[point.row][point.col]
    else
      nil
    end
  end

  def winning_move?(point)
    get_combinations(point).any? do |line|
      line.each_cons(4).any? do |window|
        window.all? && window.uniq.size == 1
      end
    end
  end

  private

  attr_reader :board
end
