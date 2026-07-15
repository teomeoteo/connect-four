# frozen_string_literal: true

require_relative 'board'
# Represents the Win Condition Checker for the Connect Four Board
# Responsible for checking if a win condition is satisfied
class WinChecker
  def initialize(board = Board.new)
    @board = board
  end

  def winning_move?
    current_grid = board.to_matrix
    true
  end

  private

  attr_reader :board
end
