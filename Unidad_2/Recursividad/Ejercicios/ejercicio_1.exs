defmodule Factorial do
  @moduledoc"""
   Implementar una función recursiva que calcule el factorial de un
   número entero. Caso base: 0! = 1. Caso recursivo: n! = n * (n-1)!. Si el número es negativo, retornar un mensaje de error.
  """
  def main do
    case factorial(5) do
      :error -> IO.puts("Error, el número no puede ser negativo. ")
      resultado -> IO.puts ("Resultado del factorial es: #{resultado}")
    end
  end

  def factorial(0) do
    1
  end

  def factorial(n) do
    n * factorial(n-1)
  end

  def factorial(n) when n < 0, do: :error

end

Factorial.main()
