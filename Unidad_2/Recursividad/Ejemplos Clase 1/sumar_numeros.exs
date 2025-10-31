defmodule SumarNumeros do
 @moduledoc"""
 Se realizar el n-1
  cuando es cero (caso base) empieza a realizar lo que faltaba en este caso mostrar el mensaje y realizar la suma
 """
  def main do
    #suma_recursiva(5)
    IO.puts("Suma total #{suma_recursiva(5)}")
  end

  #No de cola
  def suma_recursiva(0) do #Caso base
    0
  end

  def suma_recursiva(n) do #Caso recursivo
    IO.puts("Sumando numero #{n}. ")
    n + suma_recursiva(n-1)
  end

  #De cola, directo, lineal
  def suma_numeros(0, cont) do
    cont
  end

  def suma_numeros(n, cont) do
    suma_numeros2(n-1, cont + n)
  end
end

SumarNumeros.main()
