defmodule Main do
  def main do
    {:ok, piezas} = Pieza.leer_csv("piezas.csv")
    {:ok, movimientos} = Movimiento.leer_csv("movimientos.csv")

    # --- Punto 1B ---
    IO.puts("Piezas con stock menor que 50:")
    IO.inspect(Pieza.contar_stock_menor(piezas, 50))

    # --- Punto 2 ---
    piezas_actualizadas = Movimiento.aplicar_movimientos(piezas, movimientos)
    Movimiento.escribir_csv(piezas_actualizadas, "inventario_actual.csv")

    # --- Punto 3 ---
    total = contar_unidades_en_rango(movimientos, "2025-09-01", "2025-09-30")
    IO.puts("Total de unidades movidas en el rango: #{total}")

    # --- Punto 4 ---
    IO.inspect(eliminar_duplicados(piezas_actualizadas))
  end

  # Punto 3: Recursivo cantidad movida entre fechas
  def contar_unidades_en_rango([], _ini, _fin), do: 0

  def contar_unidades_en_rango(
        [%Movimiento{fecha: f, cantidad: c} | resto],
        ini,
        fin
      ) do
    if f >= ini and f <= fin do
      c + contar_unidades_en_rango(resto, ini, fin)
    else
      contar_unidades_en_rango(resto, ini, fin)
    end
  end

  # Punto 4: Eliminar duplicados preservando primero
  def eliminar_duplicados(lista), do: eliminar_rec(lista, [])

  defp eliminar_rec([], acc), do: Enum.reverse(acc)

  defp eliminar_rec([%Pieza{codigo: cod} = p | resto], acc) do
    if Enum.any?(acc, fn %Pieza{codigo: c} -> c == cod end) do
      eliminar_rec(resto, acc)
    else
      eliminar_rec(resto, [p | acc])
    end
  end
end

Main.main()
