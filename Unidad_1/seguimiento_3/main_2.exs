defmodule Main2 do
  @moduledoc"""
  Control de Inventario de una Librería
  Una librería quiere un sistema de control de inventario que permita registrar los libros disponibles.
  """
  def ejercicio2 do
    titulo_libro= Util.input("Ingresa el titulo del libro:", :string)
    cantidad_disponible= Util.input("Ingresa la cantidad disponible del libro que ingresaste:", :integer)
    precio_unitario=Util.input("Ingresa el precio unitario del libro:", :float)
    valor_total_inventario= cantidad_disponible * precio_unitario
    mensaje="El titulo del libro es: #{titulo_libro},\n
    La catidad disponible es de: #{cantidad_disponible} unidades, \n
    El precio unitario es de: $#{Float.round(precio_unitario,2)}, \n
    El libro #{titulo_libro} tiene #{cantidad_disponible} unidades, con un valor total de $#{Float.round(valor_total_inventario,2)}."
    Util.show_message(mensaje)
  end
end

Main2.ejercicio2()
