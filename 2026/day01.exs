frequencies =
  File.stream!("day01.txt")
  |> Stream.map(&String.trim/1)
  |> Stream.map(&String.to_integer/1)
  |> Enum.frequencies()

product_by_frequency = fn map, direction ->
  Enum.sort_by(map, fn {_k, v} -> v end, direction)
  |> Enum.take(3)
  |> Enum.product_by(fn {k, _v} -> k end)
end

Enum.map([{frequencies, :desc}, {frequencies, :asc}], fn {map, dir} ->
  Task.async(fn -> product_by_frequency.(map, dir) end)
end)
|> Task.await_many()
|> Enum.each(&IO.puts/1)
