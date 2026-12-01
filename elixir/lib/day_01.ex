defmodule Aoc2026.Day01 do
  def part_1 do
    lines = Aoc2026.read_lines!(1, 1)
    numbers = Enum.map(lines, &String.to_integer/1)
    counts = Enum.frequencies(numbers)

    counts
    |> Enum.sort_by(fn {_k, v} -> v end)
    |> Enum.reverse()
    |> Enum.take(3)
    |> Enum.product_by(fn {number, _count} -> number end)
  end

  def part_2 do
    lines = Aoc2026.read_lines!(1, 1)
    numbers = Enum.map(lines, &String.to_integer/1)
    counts = Enum.frequencies(numbers)

    counts
    |> Enum.sort_by(fn {_k, v} -> v end)
    |> Enum.take(3)
    |> Enum.product_by(fn {number, _count} -> number end)
  end
end
