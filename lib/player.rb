# frozen_string_literal: true

# Represents a player of the Connect four game and holds player parameters.
class Player
  attr_reader :name, :piece

  def initialize(name = 'Teo', piece = "\u{1F7E4}")
    @name = name
    @piece = piece
  end
end
