defmodule Day01.Second do
  def main() do
    IO.stream(:stdio, :line)
    |> Stream.map(fn line ->
      line |>  String.trim() |>  String.to_integer()
    end)
    |> Enum.frequencies()
    |> Enum.sort(fn {_id1, freq1}, {_id2, freq2} -> freq1 >= freq2 end)
    |> Enum.reverse()
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(&Kernel.*/2)
  end
end

Day01.Second.main() |> IO.inspect()
