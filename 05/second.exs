defmodule Day05.Second do
  @max_digits 4

  def main(io) do
    buttons =
      IO.read(io, :line)
      |> String.trim()
      |> String.split(" ")

    ops = buttons |> Enum.map(&parse/1) |> Enum.map(&guarded(&1, @max_digits))

    numbers = MapSet.new([0])
    queue = Enum.map(ops, &{0, &1})

    walk(queue, numbers, ops)
  end

  def walk([], numbers, _ops) do
    numbers
  end

  def walk([{number, op} | queue], numbers, ops) do
    candidate = op.(number)

    case candidate in numbers do
      false ->
        queue =
          Enum.reduce(ops, queue, fn op, queue ->
            [{candidate, op} | queue]
          end)

        walk(queue, MapSet.put(numbers, candidate), ops)

      true ->
        walk(queue, numbers, ops)
    end
  end

  defp guarded(op, max_digits) do
    fn number ->
      candidate = op.(number)

      if candidate |> Integer.to_string() |> String.length() > max_digits do
        number
      else
        candidate
      end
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

:stdio |> Day05.Second.main() |> Enum.reduce(&Kernel.+/2) |> IO.inspect()
