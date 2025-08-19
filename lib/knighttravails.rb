# frozen_string_literal: true

def valid_field?(field)
  valid_type = field.is_a?(Array) && field.size == 2
  return false unless valid_type
  valid_values = (0..7).include?(field[0]) && (0..7).include?(field[1])
  valid_values
end

def knight_moves(start, target)
  return puts "Invalid field" unless valid_field?(start) && valid_field?(target)
end


knight_moves([0,1], [7,7])
