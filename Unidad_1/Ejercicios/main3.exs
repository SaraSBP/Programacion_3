defmodule Main do
  @moduledoc"""
  Módulo principal que calcula el salario neto de un empleado,
  considerando un máximo de 160 horas como base y el pago de
  horas extras al 125% del valor por hora.
  """

  @doc"""
  Punto de entrada principal del programa.

  Solicita los datos del empleado mediante `Util.input_data/1`,
  convierte las horas y el valor por hora a enteros,
  calcula el salario neto usando `calcular_salario/2`
  y finalmente muestra el resultado con `Util.show_message/1`.
  """
  def main() do
    nombre = Util.input_data("Ingresa tu nombre:")
    horas_string = Util.input_data("Ingresa tus horas trabajadas:")
    valor_string = Util.input_data("Ingresa el valor por hora:")

    # convertir a enteros
    horas = String.to_integer(horas_string)
    valor = String.to_integer(valor_string)

    # calcular salario
    salario_neto = calcular_salario(horas, valor)

    # mostrar mensaje
    Util.show_message("El salario neto de #{nombre} es: $#{salario_neto}")
  end

  @doc"""
  Calcular horas extras del salario
  """
  def calcular_horas_extras(horas, valor) do
    if horas > 160 do
      horas_extra = horas - 160
      trunc(horas_extra * valor * 1.25)
    else
      0
    end
  end

  @doc"""
  Calcular salario con salario base y pago extra
  """
  def calcular_salario(horas, valor) do
    salario_base = horas_base(horas) * valor
    pago_extra = calcular_horas_extras(horas, valor)
    salario_base + pago_extra
  end

  @doc"""
  Calcular cantidad de horas base dependiendo de las horas ingresadas
  """
  def horas_base(horas) do
    if horas >160 do
      160
    else
      horas
    end
  end

end

Main.main()
