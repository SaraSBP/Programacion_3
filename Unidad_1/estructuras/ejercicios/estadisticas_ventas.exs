defmodule EstadisticasVentas do
  @moduledoc """
  Estadísticas de ventas:
  1. Una tienda guarda sus ventas en una lista de mapas, cada uno con claves :producto y :monto.
  2. Calcular con Enum.reduce/3 la suma total de las ventas.
  3. Usar Enum.group_by/2 para agrupar las ventas por producto.
  4. Convertir el mapa agrupado en una lista de tuplas {producto, lista_de_ventas}.
  5. Mostrar el producto con mayor número de ventas usando Enum.max_by/2.
  """

  def main do
    ventas = registrar_ventas()
    sumar_montos(ventas)
    ventas_agrupadas = agrupar_ventas_por_producto(ventas)
    lista_tuplas = mapa_agrupado_a_lista_de_tuplas(ventas_agrupadas)
    {producto, ventas_del_producto} = producto_con_mas_ventas(lista_tuplas)

    #IO.puts("El producto con mayor número de ventas es: #{producto}, con #{length(ventas_del_producto)} venta(s).")
  end

  # 1. Crear lista de ventas
  def registrar_ventas do
    ventas = [
      %{producto: "Laptop", monto: 6000000},
      %{producto: "Tablet", monto: 500000},
      %{producto: "Lapiz Optico", monto: 100000},
      %{producto: "Laptop", monto: 6500000}, # agrego otra venta de Laptop para ver el agrupamiento
      %{producto: "Tablet", monto: 550000}
    ]
    IO.inspect(ventas, label: "Lista de ventas")
    ventas
  end

  # 2. Calcular la suma total
  def sumar_montos(ventas) do
    total_ventas = Enum.reduce(ventas, 0, fn venta, acc -> acc + venta.monto end)
    IO.puts("Total de ventas: #{total_ventas}")
    total_ventas
  end

  # 3. Agrupar por producto
  def agrupar_ventas_por_producto(ventas) do
    ventas_agrupadas = Enum.group_by(ventas, fn venta -> venta.producto end)
    IO.inspect(ventas_agrupadas, label: "Ventas agrupadas por producto")
    ventas_agrupadas
  end

  # 4. Convertir el mapa agrupado en lista de tuplas
  def mapa_agrupado_a_lista_de_tuplas(ventas_agrupadas) do
    lista_tuplas = Enum.into(ventas_agrupadas, [])
    IO.inspect(lista_tuplas, label: "Mapa convertido en lista de tuplas")
    lista_tuplas
  end

  # 5. Producto con mayor número de ventas
  def producto_con_mas_ventas(lista_tuplas) do
    Enum.max_by(lista_tuplas, fn {_producto, ventas} -> length(ventas) end)
  end

  def producto_con_mas_ventas_2 (ventas_agrupadas) do

end

EstadisticasVentas.main()
