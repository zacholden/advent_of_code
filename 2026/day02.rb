input = File.read("day02.txt")

TRACK = "roygbv".chars
LOOKUP = TRACK.product(TRACK).each_with_object({}) do |pair, hash|
  distance =
    if pair.first == pair.last
      TRACK.length
    else
      (TRACK.index(pair.last) - TRACK.index(pair.first)) % TRACK.length
    end

  hash[pair] = distance
end

def distance_travelled(input)
  location = 0
  distance = 0

  input.chars.each do |i|
    target = TRACK.index(i)
    current = TRACK[location]
    travel = LOOKUP.fetch([current, i])

    location = target
    distance += travel
  end

  distance
end

# part 1

puts distance_travelled(input)

# part 2

letters = input.chars.tally
modified_input = ""
letter = TRACK.first

loop do
  amount = letters.delete(letter)
  new_letter = letters.keys.max_by { |other| LOOKUP.fetch([letter, other]) }

  modified_input = modified_input + (letter * amount)
  letter = new_letter

  break if letters.empty?
end

puts distance_travelled(modified_input)
