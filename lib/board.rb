# frozen_string_literal: true

require_relative 'column'
# Represents the board which will hold the columns for the Connect Four game.
# responsible for managing and controlling column flow.
class Board
  attr_reader :columns

  def initialize(column = Column.new)
    @columns = Array.new(7) { column }
  end

  def select_column(number)
    columns[number - 1]
  end

  def to_matrix
    columns.reduce([]) do |columns, column|
      columns << column.holes
    end
  end
end
