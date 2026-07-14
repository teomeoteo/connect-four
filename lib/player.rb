# frozen_string_literal: true

class Player
  attr_reader :name, :piece

  def initialize(name = 'Teo', piece = "\u{1F7E4}")
    @name = name
    @piece = piece
  end
end
