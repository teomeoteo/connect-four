# frozen_string_literal: true

require_relative 'board'
require_relative 'win_checker'
# Represents the manager of the core logic of the game
# Responsible for playing moves and checking for a win
class Engine
  attr_reader :board, :checker, :color_one, :color_two, :current_player

  def initialize(board = Board.new, checker = WinChecker.new(board))
    @board = board
    @checker = checker
    @color_one = "\u{1F534}"
    @color_two = "\u{1F535}"
    @current_player = color_one
  end

  def play_move(hole)
    board.select_column(hole).drop(current_player)
  end

  def swap_players
    players = [color_one, color_two]
    @current_player = players.find { |color| color != current_player }
  end

  def check_win?(move)
    point = pointify(move)
    checker.winning_move?(point)
  end

  def tie?
    board.to_matrix.flatten.none?(&:nil?)
  end

  def pointify(move)
    column_index = board.columns.index(board.select_column(move))
    piece_index = # index skips nil anyway so this returns the first non-nil
      board.select_column(move).holes.index do |el|
        el
      end
    Point.new(column_index, piece_index)
  end
end
