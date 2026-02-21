defmodule Bowling do
  def score(game) do
    rolls =
      game
      |> Enum.flat_map(fn
        [a, b, c] -> [a, b, c]
        [a, b] -> [a, b]
      end)
      |> Enum.reject(&is_nil/1)

    score_rolls(rolls, 10)
  end

  defp score_rolls(_, 0), do: 0

  defp score_rolls([10 | rest], frames_left) do
    bonus = rest |> Enum.take(2) |> Enum.sum()
    10 + bonus + score_rolls(rest, frames_left - 1)
  end

  defp score_rolls([a, b | rest], frames_left) when a + b == 10 do
    10 + hd(rest) + score_rolls(rest, frames_left - 1)
  end

  defp score_rolls([a, b | rest], frames_left) do
    a + b + score_rolls(rest, frames_left - 1)
  end
end