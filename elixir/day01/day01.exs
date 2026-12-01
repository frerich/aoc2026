ids =
  "input.txt"
  |> File.read!()
  |> String.split("\n", trim: true)
  |> Enum.map(&String.to_integer/1)

freqs = Enum.frequencies(ids)

sorted_ids =
  freqs
  |> Enum.sort_by(fn {_id, count} -> count end, :desc)
  |> Enum.map(fn {id, _count} -> id end)

sorted_ids |> Enum.take(3) |> Enum.product() |> IO.puts()
sorted_ids |> Enum.reverse() |> Enum.take(3) |> Enum.product() |> IO.puts()
