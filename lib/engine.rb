# frozen_string_literal: true

require_relative 'board'
require_relative 'win_checker'
# Responsible for managing the core logic and flow of the game
class Engine
  attr_reader :board, :checker, :color_one, :color_two, :current_player

  def initialize(board = Board.new, checker = WinChecker.new(board))
    @board = board
    @checker = checker
    @color_one = "\u{1F534}"
    @color_two = "\u{1F7E1}"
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

  def pointify(move)
    column_index = board.columns.index(board.select_column(move))
    piece_index = board.select_column(move).holes.index { |el| el }
    Point.new(column_index, piece_index)
  end
end
