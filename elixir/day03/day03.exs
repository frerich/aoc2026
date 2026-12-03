defmodule Day03 do
  def parse(input) do
    for {line, y} <- Enum.with_index(String.split(input, "\n", trim: true)),
        {?#, x} <- Enum.with_index(to_charlist(line)),
        into: MapSet.new() do
      {x, y}
    end
  end

  def part1(trees) do
    pairs =
      for {x0, y0} <- trees, {x1, y1} <- trees, x1 > x0, y1 > y0, y1 - y0 == x1 - x0 do
        {{x0, y0}, {x1, y1}}
      end

    Enum.count(pairs, fn {{x0, y0}, {x1, y1}} ->
      MapSet.member?(trees, {x0, y1}) and MapSet.member?(trees, {x1, y0})
    end)
  end

  def part2(trees) do
    pairs =
      for {x0, y0} <- trees, {x1, y1} <- trees, x1 > x0, y1 >= y0 do
        {{x0, y0}, {x1, y1}}
      end

    Enum.count(pairs, fn {{x0, y0}, {x1, y1}} ->
      dx = x1 - x0
      dy = y1 - y0

      MapSet.member?(trees, {x0 - dy, y0 + dx}) and MapSet.member?(trees, {x1 - dy, y1 + dx})
    end)
  end
end

trees = Day03.parse(File.read!("input.txt"))

trees |> Day03.part1() |> IO.puts()
trees |> Day03.part2() |> IO.puts()
