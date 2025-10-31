defmodule Main4 do
  @moduledoc"""
  Cálculo del Salario de un Empleado
  Una empresa necesita calcular el salario total de un empleado.
  El programa debe:
  1. Pedir el nombre del empleado (texto).
  2. Ingresar el salario base (real).
  3. Ingresar el número de horas extras trabajadas (entero).
  4. Cada hora extra se paga al 1.5x del valor de una hora normal.
  5. Mostrar el salario total del empleado.
  """
  def ejercicio4 do
    nombre= Util.input("Ingresa tu nombre:", :string)
    salario_base= Util.input("Ingresa tu salario base :", :float)
    horas_extras =Util.input("Ingresa el número de horas extras que trabajaste:", :integer)
    valor_horas_extra= calcular_valor_hora_extra(horas_extras, salario_base)
    salario_total= calcular_salario_total(salario_base, valor_horas_extra)
    mensaje= "El salario total de #{nombre} es de: $#{Float.round(salario_total,2)}."
    Util.show_message(mensaje)

  end

  def calcular_valor_hora_extra(horas_extras, salario_base) do
    valor_hora_normal= salario_base / 173
    valor_hora_extra = valor_hora_normal * 1.5 * horas_extras
  end

  def calcular_salario_total(salario_base, valor_horas_extra) do
    salario_total= salario_base + valor_horas_extra
  end

end

Main4.ejercicio4()
