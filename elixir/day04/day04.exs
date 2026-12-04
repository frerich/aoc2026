defmodule Day04 do
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&to_charlist/1)
    |> Enum.sum_by(&solve/1)
  end

  def solve(barcode) do
    solve(barcode, 0, [[]])
  end

  def solve(barcode, index, instructions) do
    instructions =
      case Enum.at(barcode, index) do
        ?? -> for inst <- instructions, color <- ~c"roygbv", do: inst ++ [color]
        color -> for inst <- instructions, do: inst ++ [color]
      end

    if Enum.any?(instructions, &matches?(barcode, &1)) do
      index + 1
    else
      solve(barcode, index + 1, instructions)
    end
  end

  def matches?(barcode, instructions) do
    barcode
    |> Enum.zip(Stream.cycle(instructions))
    |> Enum.all?(fn {color, instr} ->
      color == ?? or color == instr
    end)
  end
end

input = File.read!("input.txt")

input |> Day04.part1() |> IO.puts()
