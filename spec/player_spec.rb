# frozen_string_literal: true

require_relative '../lib/player'

RSpec.describe Player do
  subject(:player) { Player.new('Teo', "\u{1F534}") }
end
