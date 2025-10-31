defmodule Main5 do
  @moduledoc"""
    Registro de Vehículos en un Peaje
    Un sistema de peajes debe registrar información de los vehículos que pasan. Se solicita:
    1. Ingresar la placa del vehículo (texto).
    2. Ingresar el tipo de vehículo (Carro, Moto, Camión) (texto).
    3. Ingresar el peso del vehículo en toneladas (real).
    4. Asignar una tarifa según el tipo de vehículo:
      ○ Carro: $10,000
      ○ Moto: $5,000
      ○ Camión: $20,000 + $2,000 por tonelada adicional.
    5. Retornar una tupla con {placa, tipo, tarifa final}.
  """

  def ejercicio5 do
    placa= Util.input("Ingresa la placa del vehiculo:", :string)
    tipo_vehiculo= Util.input("Ingresa el tipo de vehiculo (Carro, Moto, Camion):", :string)
    |> string.downcase()
    peso_vehiculo= Util.input("Ingresa el peso del vehiculo en toneladas:", :float)
    {tipo_vehiculo, tarifa} = calcular_tarifa(tipo_vehiculo, peso_vehiculo)
    resultado = {placa, tipo_vehiculo, tarifa}
    Util.show_message("Vehiculo #{inspect(resultado)}")

    # Retornar la tupla
    resultado
  end

  def calcular_tarifa(tipo_vehiculo,peso_vehiculo) do
    if tipo_vehiculo == "carro" do
      tarifa = 10000
      {tipo_vehiculo, tarifa}
    else
      if tipo_vehiculo == "moto" do
        tarifa = 5000
        {tipo_vehiculo, tarifa}
      else
        if tipo_vehiculo == "camion" do
          tarifa = 20000 +(peso_vehiculo*2000)
          {tipo_vehiculo, tarifa}
        else
          tarifa = 0
          {tipo_vehiculo, tarifa}
        end
      end
    end
  end

end
Main5.ejercicio5()
