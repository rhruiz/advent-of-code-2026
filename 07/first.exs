defmodule Day05.First do
  defmodule Point do
    defstruct [:x, :y, depends_on: [], delta: nil, between: nil]
  end

  def main(io) do
    locations =
      IO.stream(io, :line)
      |> Stream.map(&String.trim/1)
      |> Stream.map(&String.split(&1, " "))
      |> Enum.reduce(%{}, &parse/2)

    resolve(["SHOVEL"], locations)
  end

  def resolve([], acc) do
    acc
  end

  def resolve([head | stack], acc) do
    point = acc[head]

    case Enum.reject(point.depends_on, &known?(acc[&1])) do
      [] ->
        new_acc = Map.put(acc, head, assign(point, acc))
        resolve(stack, new_acc)

      deps ->
        new_stack = Enum.reduce(deps, [head | stack], &[&1 | &2])
        resolve(new_stack, acc)
    end
  end

  def assign(%{between: [left, right]} = point, acc) do
    %{point | x: div(acc[right].x + acc[left].x, 2), y: div(acc[right].y + acc[left].y, 2)}
  end

  def assign(%{delta: {ref, {dx, dy}}} = point, acc) do
    %{point | x: acc[ref].x + dx, y: acc[ref].y + dy}
  end

  def known?(point) do
    point.x && point.y
  end

  def parse([id, "is", "at", coord], acc) do
    [x, y] = coord |> String.split(",") |> Enum.map(&String.to_integer/1)

    point = %Point{x: x, y: y}

    Map.put(acc, id, point)
  end

  def parse([id, "is", delta, "from", ref], acc) do
    [dx, dy] = delta |> String.split(",") |> Enum.map(&String.to_integer/1)

    point = %Point{delta: {ref, {dx, dy}}, depends_on: [ref]}

    Map.put(acc, id, point)
  end

  def parse([id, "is", "between", left, "and", right], acc) do
    point = %Point{between: [left, right], depends_on: [left, right]}

    Map.put(acc, id, point)
  end
end

:stdio |> Day05.First.main() |> Map.get("SHOVEL") |> IO.inspect()
