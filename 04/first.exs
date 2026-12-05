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

    # barcodes |> Enum.drop(2) |> hd() |>  min_instructions(4)

  end

  defp min_instructions(barcode, mask_size) do
    Enum.reduce_while(
      0..(String.length(barcode) - 1),
      %{},
      fn k, buff ->
        color = String.at(barcode, k)

        if color != "?" do
          mod_index = Integer.mod(k, mask_size)

          if Map.has_key?(buff, mod_index) do
            if buff[mod_index] != color do
              {:halt, nil}
            else
              {:cont, buff}
            end
          else
            {:cont, Map.put(buff, mod_index, color)}
          end
        else
          {:cont, buff}
        end
      end
    )
  end
end

:stdio |> Day04.First.main() |> Enum.sum() |> IO.inspect()
