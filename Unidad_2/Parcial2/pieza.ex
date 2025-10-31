defmodule Pieza do
  defstruct codigo: "", nombre: "", valor: 0, unidad: "", stock: 0

  # A. Leer archivo piezas.csv
  def leer_csv(nombre_archivo) do
    case File.read(nombre_archivo) do
      {:ok, contenido} ->
        lineas = String.split(contenido, "\n", trim: true)
        piezas = parsear_lineas(lineas, [])
        {:ok, piezas}

      {:error, razon} ->
        {:error, razon}
    end
  end

  # --- Función recursiva para parsear cada línea ---
  defp parsear_lineas([], acc), do: Enum.reverse(acc)

  defp parsear_lineas([linea | resto], acc) do
    case String.split(String.trim(linea), ",") do
      [codigo, nombre, valor_str, unidad, stock_str] ->
        with {valor, ""} <- Integer.parse(valor_str),
             {stock, ""} <- Integer.parse(stock_str) do
          pieza = %Pieza{codigo: codigo, nombre: nombre, valor: valor, unidad: unidad, stock: stock}
          parsear_lineas(resto, [pieza | acc])
        else
          _ -> parsear_lineas(resto, acc) # ignora líneas inválidas
        end

      _ -> parsear_lineas(resto, acc)
    end
  end

  # B. Contar recursivamente piezas con stock < t
  def contar_stock_menor([], _t), do: 0
  def contar_stock_menor([%Pieza{stock: stock} | resto], t) when stock < t, do: 1 + contar_stock_menor(resto, t)
  def contar_stock_menor([_ | resto], t), do: contar_stock_menor(resto, t)
end
