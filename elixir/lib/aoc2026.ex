defmodule Aoc2026 do
  def read_lines!(day, part) do
    padded_day =
      Integer.to_string(day)
      |> String.pad_leading(2, "0")

    File.read!("input/day_#{padded_day}_#{part}.txt")
    |> String.trim()
    |> String.split("\n")
  end
end
