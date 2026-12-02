defmodule Aoc2026 do
  def read_input!(day) do
    padded_day =
      Integer.to_string(day)
      |> String.pad_leading(2, "0")

    File.read!("input/day_#{padded_day}.txt")
    |> String.trim()
  end

  def read_test_input! do
    File.read!("input/test.txt")
    |> String.trim()
  end

  def read_lines!(day) do
    read_input!(day)
    |> String.split("\n")
  end
end
