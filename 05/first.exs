defmodule Day05.First do
  def main(io) do
    buttons =
      IO.read(io, :line)
      |> String.trim()
      |> String.split(" ")

    ops = Enum.map(buttons, &parse/1)
    numbers = MapSet.new([0])

    for _ <- 0..2, reduce: numbers do
      numbers ->
        run_round(numbers, ops)
    end
  end

  defp run_round(numbers, ops) do
    for op <- ops, number <- numbers, reduce: numbers do
      numbers ->
        MapSet.put(numbers, op.(number))
    end
  end

  defp parse(button)

  defp parse("[oct]") do
    fn content ->
      content |> Integer.to_string(8) |> String.to_integer()
    end
  end

  defp parse("[bksp]") do
    &div(&1, 10)
  end

  defp parse(<<"[*", multiplier::8, "]">>) do
    multiplier = multiplier - ?0

    fn content ->
      content * multiplier
    end
  end

  defp parse(<<"[/", dividend::8, "]">>) do
    dividend = dividend - ?0

    fn content ->
      div(content, dividend)
    end
  end

  defp parse(<<"[", find::binary-size(1), "->", replacement::binary-size(1), "]">>) do
    fn content ->
      content
      |> Integer.to_string()
      |> String.replace(find, replacement)
      |> String.to_integer()
    end
  end

  defp parse(<<"[", digit::8, "]">>) do
    digit = digit - ?0

    fn content ->
      content * 10 + digit
    end
  end
end

:stdio |> Day05.First.main() |> Enum.reduce(&Kernel.+/2) |>  IO.inspect()
