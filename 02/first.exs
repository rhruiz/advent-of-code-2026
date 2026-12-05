defmodule Day02.First do
  @waypoints ~c"roygbv"
  @count Enum.count(@waypoints)
  @index @waypoints
         |> Enum.with_index()
         |> Enum.into(%{})

  def main() do
    program =
      IO.stream(:stdio, :line)
      |> Stream.map(&String.trim/1)
      |> Stream.flat_map(&String.to_charlist/1)
      |> Enum.into([])

    walk(program, hd(@waypoints), 0)
  end

  def walk([], _current, distance) do
    distance
  end

  def walk([instruction | tail], current, distance) do
    delta =
      if @index[instruction] > @index[current] do
        @index[instruction] - @index[current]
      else
        @index[instruction] - @index[current] + @count
      end

    walk(tail, instruction, distance + delta)
  end
end

Day02.First.main() |> IO.inspect()
