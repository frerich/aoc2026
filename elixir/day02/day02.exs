defmodule Day02 do
  def travel(program), do: step([?r | program], 0)

  def extend(program) do
    freqs = Enum.frequencies(program)

    for color <- ~c"rvbgyo", freqs[color] != nil, _i <- 1..freqs[color] do
      color
    end
  end

  defp step([_], acc), do: acc
  defp step([from, to | rest], acc), do: step([to | rest], acc + distance(from, to))

  defp distance(from, to) do
    i = Enum.find_index(~c"roygbv", &(&1 == from))
    j = Enum.find_index(~c"roygbv", &(&1 == to))

    if i < j do
      j - i
    else
      6 - (i - j)
    end
  end
end

program = File.read!("input.txt") |> String.trim() |> to_charlist()

program |> Day02.travel() |> IO.puts()
program |> Day02.extend() |> Day02.travel() |> IO.puts()
