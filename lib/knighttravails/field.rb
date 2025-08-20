# frozen_string_literal: true
class Field
  attr_accessor :x, :y, :previous, :moves
  def initialize(coords, previous = nil)
    @x, @y = valid_field?(coords) ? coords : [nil, nil]
    puts("Invalid coordinates #{x} #{y}") if x.nil?
    @previous = previous
  end

  def ==(other)
    other.is_a?(Field) && @x == other.x && @y == other.y
  end

  def valid_field?(field)
    valid_type = field.is_a?(Array) && field.size == 2
    return false unless valid_type
    (0..7).include?(field[0]) && (0..7).include?(field[1])
  end

  def moves
    moves = [
      [x - 1, y - 2],
      [x - 1, y + 2],
      [x + 1, y - 2],
      [x + 1, y + 2],
      [x - 2, y - 1],
      [x - 2, y + 1],
      [x + 2, y - 1],
      [x + 2, y + 1],
    ]
    moves.filter_map { |move| move if valid_field?(move) }
  end
end
