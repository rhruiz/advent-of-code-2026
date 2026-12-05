defmodule Day02.Second do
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

    tally = Enum.frequencies(program)

    walk(?r, @count * Map.get(tally, ?r, 0), Map.delete(tally, ?r))
  end

  def walk(_, distance, tally) when map_size(tally) == 0 do
    distance
  end

  def walk(current, distance, tally) do
    {next, count} =
      tally |> Enum.sort(fn {wpa, _}, {wpb, _} -> @index[wpa] >= @index[wpb] end) |> hd()

    delta =
      if @index[next] > @index[current] do
        @index[next] - @index[current]
      else
        @index[next] - @index[current] + @count
      end

    walk(
      next,
      distance + delta + @count * (count - 1),
      Map.delete(tally, next)
    )
  end
end

Day02.Second.main() |> IO.inspect()
