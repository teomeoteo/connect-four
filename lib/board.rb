# frozen_string_literal: true

# Represents the board which will hold the columns for the Connect Four
# game. It is responsible for managing columns

require_relative 'column'

class Board
  attr_reader :columns

  def initialize(column = Column.new)
    @columns = Array.new(7) { column }
  end
end
