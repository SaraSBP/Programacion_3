defmodule Main3 do
  @moduledoc"""
  Conversión de Unidades de Temperatura
  Se requiere un programa que convierta temperaturas entre Celsius, Fahrenheit y Kelvin.
  """
  def ejercicio3 do
    nombre= Util.input("Ingresa tu nombre:", :string)
    temperatura_celcius= Util.input("Ingresa la temperatura en grados celcius que quieres convertir:", :float)
    temperatura_fahrenheit=(temperatura_celcius *9/5)+32
    temperatura_kelvin= temperatura_celcius + 273.15
    mensaje="Hola #{nombre}, la temperatura es:
    \n -#{Float.round(temperatura_fahrenheit,1)} °F
    \n -#{Float.round(temperatura_kelvin,1)} °K"
    Util.show_message(mensaje)
  end

end

Main3.ejercicio3()
