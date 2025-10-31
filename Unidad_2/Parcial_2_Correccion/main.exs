defmodule Main do
  def main do
    # Punto 1
    piezas = Pieza.leer_csv("piezas.csv")
    movimientos = Movimiento.leer_csv("movimientos.csv")

    IO.inspect(piezas, label: "\nPiezas con el inventario inicial")

    umbral = 20
    piezas_stock_umbral = Pieza.contar_piezas_stock(piezas, umbral)
    IO.puts("\nExisten #{piezas_stock_umbral} piezas con stock menor a #{umbral} unidades.")

    # Punto 2
    inventario_actual = Movimiento.aplicar_movimientos(piezas, movimientos)
    IO.inspect(inventario_actual, label: "\nInventario actualizado")
    Movimiento.escribir_csv(inventario_actual, "inventario_actual.csv")

    # Punto 3
    fecha_inicio = "2025-10-13"
    fecha_fin = "2025-10-15"
    suma_total_piezas_movidas = Movimiento.sumar_movimientos_en_rango(movimientos, fecha_inicio, fecha_fin)
    IO.puts("\nLa cantidad total de unidades movidas entre #{fecha_inicio} y #{fecha_fin} es: #{suma_total_piezas_movidas}")

    # Punto 4
    piezas_sin_duplicados = Pieza.eliminar_duplicados(piezas)
    IO.inspect(piezas_sin_duplicados, label: "\nLista de piezas sin duplicados :")
  end
end

Main.main()
