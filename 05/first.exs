defmodule Day05.First do
  def main(io) do
    buttons =
      IO.read(io, :line)
      |> String.trim()
      |> String.split(" ")

    ops = Enum.map(buttons, &parse/1)

    numbers = MapSet.new([0])

    numbers
    |> run_round(ops)
    |> run_round(ops)
    |> run_round(ops)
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
    fn content ->
      case to_charlist(content) do
        [_] -> 0
        _ -> div(content, 10)
      end
    end
  end

  defp parse(<<"[*", multiplier :: binary-size(1), "]">>) do
    fn content ->
      content * String.to_integer(multiplier)
    end
  end

  defp parse(<<"[/", dividend :: binary-size(1), "]">>) do
    fn content ->
      div(content, String.to_integer(dividend))
    end
  end

  defp parse(<<"[", find :: binary-size(1), "->", replacement :: binary-size(1), "]">>) do
    fn content ->
      content
      |> Integer.to_string()
      |> String.replace(find, replacement)
      |> String.to_integer()
    end
  end

  defp parse(<<"[", digit :: binary-size(1), "]">>) do
    fn content ->
      content * 10 + String.to_integer(digit)
    end
  end
end

:stdio |> Day05.First.main() |> Enum.reduce(&Kernel.+/2) |>  IO.inspect()
