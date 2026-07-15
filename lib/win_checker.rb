# frozen_string_literal: true

require_relative 'board'
# Represents the Win Condition Checker for the Connect Four Board
# Responsible for checking if a win condition is satisfied
class WinChecker
  def initialize(board = Board.new)
    @board = board
  end

  def winning_move?
    true
  end
end
