defmodule SistemaDeReservas do
  @moduledoc """
  1. Se tiene una lista de reservas, donde cada reserva es un mapa con claves :cliente,
  :habitacion y :dias.
  2. Crear tres reservas.
  3. Usar Enum.reduce/3 para calcular el total de días reservados.
  4. Usar Enum.find/2 para obtener la primera reserva que tenga más de 5 días.
  5. Convertir la primera reserva en una tupla y mostrar el nombre del cliente.
  """
  def main do
    reservas = registrar_reservas()
    total_dias_reservados(reservas)
    primera_reserva = reserva_mas_de_dias(reservas)
    #primera_reserva_a_tupla(primera_reserva)
    primera_reserva_a_tupla2(primera_reserva)

  end

  def registrar_reservas do
    reservas = [
      %{cliente: "Diego Alexander", habitacion: 606, dias: 12},
      %{cliente: "Ana Maria", habitacion: 305, dias: 4},
      %{cliente: "Jorge", habitacion: 204, dias: 7}
    ]
    IO.inspect(reservas, label: "Lista de reservas")
    reservas
  end

  def total_dias_reservados(reservas) do
    total_dias = Enum.reduce(reservas, 0, fn reserva, acc -> acc + reserva.dias end)
    IO.puts("Total de días reservados: #{total_dias}")
    total_dias
  end

  def reserva_mas_de_dias(reservas) do
    primera_reserva = Enum.find(reservas, fn reserva -> reserva.dias > 5 end)
    IO.inspect(primera_reserva, label: "Primera reserva con más de 5 días")
    primera_reserva
  end

  def primera_reserva_a_tupla(primera_reserva) do
    tupla_reserva = {primera_reserva.cliente, primera_reserva.habitacion, primera_reserva.dias}
    IO.inspect(tupla_reserva, label: "Tupla de la primera reserva")
    IO.puts("Nombre del cliente de la primera reserva: #{elem(tupla_reserva, 0)}")
    tupla_reserva
  end

  def primera_reserva_a_tupla2(primera_reserva) do
    tupla_reserva = Enum.into(primera_reserva, {})
    IO.inspect(tupla_reserva, label: "Tupla de la primera reserva")
    IO.puts("Nombre del cliente de la primera reserva: #{elem(tupla_reserva, 0)}")
    tupla_reserva
  end
end

SistemaDeReservas.main()
