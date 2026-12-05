defmodule Day03.First do
  def main do
    {xmax, ymax, grid} = parse_grid()

    for x <- 0..xmax,
        y <- 0..ymax,
        Map.get(grid, {x, y}),
        x + 1 <= xmax,
        xc <- (x+1)..xmax,
        yc <- y..ymax,
        reduce: MapSet.new() do
      squares ->
        {sidex, sidey} = {xc - x, yc - y}

        candidate =
          MapSet.new([
            {x, y},
            {x + sidex, y + sidey},
            {x - sidey, y + sidex},
            {xc - sidey, yc + sidex}
          ])

        if Enum.all?(candidate, &Map.get(grid, &1)) do
          MapSet.put(squares, candidate)
        else
          squares
        end
    end
  end

  def parse_grid do
    initial = {0, 0, %{}}
    seq = Stream.unfold(0, fn x -> {x, x + 1} end)

    IO.stream(:stdio, :line)
    |> Stream.zip(seq)
    |> Enum.reduce(initial, fn {line, y}, acc ->
      line
      |> String.trim()
      |> String.to_charlist()
      |> Stream.zip(seq)
      |> Enum.reduce(acc, fn {char, x}, {xmax, ymax, grid} ->
        {
          max(x, xmax),
          max(y, ymax),
          case char do
            ?# -> Map.put(grid, {x, y}, "#")
            _ -> grid
          end
        }
      end)
    end)
  end
end

Day03.First.main() |> Enum.count() |> IO.inspect()
