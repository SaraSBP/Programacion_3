defmodule Main1 do
  @moduledoc"""
  Cálculo de Consumo de Combustible.
  Un conductor necesita calcular el consumo de combustible de su vehículo.
  """
  def ejercicio1 do
    nombre= Util.input("Ingresa tu nombre:", :string)
    distancia= Util.input("Ingresa la distancia recorrida en kilómetros:", :float)
    cantidad_combustible_consumido=Util.input("Ingresa la cantidad de combustible consumida en litros:", :float)
    rendimiento =distancia / cantidad_combustible_consumido
    mensaje="Hola #{nombre}, el rendimiento de tu vehículo es de : #{Float.round(rendimiento,2)} km/litro. "
    Util.show_message(mensaje)
  end

end

Main1.ejercicio1()
