defmodule Day04.First do
  def main(io) do
    barcodes =
      IO.stream(io, :line)
      |> Stream.map(&String.trim/1)
      |> Enum.into([])

    Enum.map(barcodes, fn barcode ->
      Enum.find(1..String.length(barcode), fn n ->
        min_instructions(barcode, n) != nil
      end)
    end)
  end

  defp min_instructions(barcode, mask_size) do
    Enum.reduce_while(
      0..(String.length(barcode) - 1),
      %{},
      fn k, buff ->
        color = String.at(barcode, k)

        if color != "?" do
          mod_index = Integer.mod(k, mask_size)
          buff = Map.put_new(buff, mod_index, color)

          if buff[mod_index] != color do
            {:halt, nil}
          else
            {:cont, buff}
          end
        else
          {:cont, buff}
        end
      end
    )
  end
end

:stdio |> Day04.First.main() |> Enum.sum() |> IO.inspect()
