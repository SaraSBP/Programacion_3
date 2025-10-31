defmodule InventarioProductos do
  @moduledoc """
  Módulo para gestionar un inventario de productos.
  """
  def main do
    productos = crear_productos()
    productos_actualizados = aumentar_precios(productos)
    mostrar_nombres_segun_stock(productos_actualizados)
  end

  # 1. Crear productos lista de mapas
  def crear_productos do
    productos = [
      %{nombre: "Iluminador Sublime", precio: 40000, stock: 10},
      %{nombre: "Rubor Sublime", precio: 30000, stock: 20},
      %{nombre: "Gloss Sublime", precio: 42000, stock: 4}
    ]
    IO.inspect(productos, label: "Lista de productos")
    productos
  end

  # 2. Aumentar precios en 10%
  def aumentar_precios(productos) do
    productos_actualizados = Enum.map(productos, fn producto ->
      %{producto | precio: producto.precio * 1.1} end)

    IO.inspect(productos_actualizados, label: "Productos con precios actualizados")
    productos_actualizados
  end

    # 2. Aumentar precios en 10%
  def aumentar_precios(productos) do
    productos_actualizados = Enum.map(productos, fn producto -> producto.precio *1.1 end)

    IO.inspect(productos_actualizados, label: "Productos con precios actualizados")
    productos_actualizados
  end

  # 3. Filtrar productos con stock > 5
  def mostrar_nombres_segun_stock(productos) do
    productos_filtrados = Enum.filter(productos, fn producto -> producto.stock > 5 end)
    nombres = Enum.map(productos_filtrados, fn producto -> producto.nombre end)
    IO.inspect(nombres, label: "Nombres de productos con stock mayor a 5")
  end
end

InventarioProductos.main()
