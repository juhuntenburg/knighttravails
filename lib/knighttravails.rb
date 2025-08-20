# frozen_string_literal: true
require_relative 'knighttravails/field'

def knight_moves(start, target)
  queue = []
  visited = []
  current = Field.new(start)
  target = Field.new(target)

  until current == target
    current.moves.each do |move|
      field = Field.new(move, previous=current)
      unless visited.include?(field)
        visited.push(field)
        queue.push(field)
      end
    end
    current = queue.shift
  end

  path = []
  while current
    path.unshift([current.x, current.y])
    current = current.previous
  end

  puts "You made it in #{path.size - 1} moves"
  path.each { |move| p move }

end

knight_moves([0, 0], [7, 7])
