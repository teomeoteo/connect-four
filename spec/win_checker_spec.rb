# frozen_string_literal: true

require_relative '../lib/win_checker'

RSpec.describe WinChecker do
  subject(:checker) { described_class.new(board) }
end
