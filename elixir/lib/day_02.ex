defmodule Aoc2026.Day02 do
  def part_1 do
    input = Aoc2026.read_input!(2)
    # input = Aoc2026.read_test_input!()

    # IDEA
    # - going around a circle mod 6 (0 through 5), in order of roygbv
    # - track current position (0-5), start at 0 (r)
    # - read next character, get value. value - current = # of steps. If value == current, # of steps = 6

    # Data defs
    # - A Position is in the range [0, 5]
    # - A Step is in the range [1, 6]
    # - An Instruction is in [r, o, y, g, b, v]
    #   * correspond to Positions [0, 1, 2, 3, 4, 5]

    # WISHLIST
    # - instruction_to_position: Instruction -> Position
    # - number_of_steps: (ins: Instruction, current_pos: Position) -> Step

    {_final_position, final_total} =
      input
      |> String.graphemes()
      |> Enum.reduce({0, 0}, fn instruction, {current_position, step_total} ->
        next_position = instruction_to_position(instruction)
        step_delta = number_of_steps(next_position, current_position)

        {next_position, step_total + step_delta}
      end)

    final_total
  end

  defp instruction_to_position(instruction) do
    case instruction do
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
    end
  end

  defp number_of_steps(next_position, current_position) do
    delta = Integer.mod(next_position - current_position, 6)
    if delta == 0, do: 6, else: delta
  end
end
