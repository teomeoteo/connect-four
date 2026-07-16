# frozen_string_literal: true

require_relative 'engine'
# Represents the UI
# Responsible for getting user input and drawing the board
class Cli
  attr_reader :engine

  def initialize(engine = Engine.new)
    @engine = engine
  end

  def start
    print_board
    loop do
      input = player_input
      engine.play_move(input)
      print_board
      if engine.check_win?(input)
        puts
        puts 'The' + ' ' + engine.current_player + ' ' + 'player' + ' ' + 'won!'
        break
      elsif engine.tie?
        puts
        puts 'A tie!'
        break
      end

      engine.swap_players
    end
  end

  def player_input
    loop do
      puts 'Please choose a valid column (1-7)..'
      input = gets.chomp.to_i
      break input if input.between?(1, 7)
    end
  end

  def print_board
    visual_rows = engine.board.to_matrix.transpose

    visual_rows.each do |row|
      formatted = row.map { |cell| cell.nil? ? "\u{26AA}" : "#{cell[0].upcase}" }.join(' ')
      puts formatted
    end
  end
end
