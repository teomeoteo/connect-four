# frozen_string_literal: true

# Represents a single vertical column on the Connect Four board,
# responsible for managing the state of its slots
class Column
  attr_reader :holes

  def initialize
    @holes = Array.new(6)
  end

  def drop(piece)
    lowest_empty_index = holes.rindex(nil)
    return false if lowest_empty_index.nil?

    holes[lowest_empty_index] = piece
    true
  end
end
