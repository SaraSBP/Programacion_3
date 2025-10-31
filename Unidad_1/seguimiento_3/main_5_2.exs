defmodule Main5_2 do
  @moduledoc """
    Registro de Vehículos en un Peaje
    Un sistema de peajes debe registrar información de los vehículos que pasan.
  """

  def ejercicio5 do
    placa = Util.input("Ingresa la placa del vehiculo:", :string)
    tipo_vehiculo = Util.input("Ingresa el tipo de vehiculo (Carro, Moto, Camion):", :string)
    peso_vehiculo = Util.input("Ingresa el peso del vehiculo en toneladas:", :float)
    {tipo_vehiculo, tarifa} = calcular_tarifa(tipo_vehiculo, peso_vehiculo)
    resultado = {placa, tipo_vehiculo, tarifa}
    mensaje = "Vehículo: #{tipo_vehiculo}\nPlaca: #{placa}\nPeso: #{peso_vehiculo} toneladas\nTarifa: $#{tarifa}"
    Util.show_message(mensaje)
    resultado
  end

  def calcular_tarifa("Carro", _peso), do: {"Carro", 10_000}
  def calcular_tarifa("Moto", _peso), do: {"Moto", 5_000}
  def calcular_tarifa("Camion", peso), do: {"Camion", 20_000 + trunc(peso * 2_000)}
  def calcular_tarifa(tipo, _peso), do: {tipo, 0}

end

Main5_2.ejercicio5()
