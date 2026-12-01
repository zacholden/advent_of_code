sorted = File.read("day01.txt").split("\n").map(&:to_i).tally.sort_by { |_k, v| v }

puts sorted.last(3).map(&:first).reduce(&:*)
puts sorted.first(3).map(&:first).reduce(&:*)
