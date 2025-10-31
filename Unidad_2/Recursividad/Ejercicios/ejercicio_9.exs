defmodule Permutaciones do
  @moduledoc """
  Permutaciones de una lista
  Dada una lista de elementos únicos,
  se requiere generar todas las permutaciones posibles de la lista usando recursividad pura.
  """

  def main do
    lista_elementos_unicos = [1, 2, 3]
    resultado = permutaciones_de_una_lista(lista_elementos_unicos)

    IO.puts("Permutaciones de #{inspect(lista_elementos_unicos)}:")
    Enum.each(resultado, fn perm -> IO.puts("#{inspect(perm)}") end)
  end

  def permutaciones_de_una_lista([]), do: [[]]

  def permutaciones_de_una_lista(lista) do
    IO.puts("Calculando permutaciones para: #{inspect(lista)}")

    Enum.flat_map(lista, fn elem ->
    resto_lista = lista -- [elem]
    IO.puts("  Eligiendo: #{inspect(elem)}, resto: #{inspect(resto_lista)}")

      Enum.map(permutaciones_de_una_lista(resto_lista), fn resto ->
        resultado = [elem | resto]
        IO.puts("    → Permutación parcial: #{inspect(resultado)}")
      resultado
      end)
    end)
  end

end

Permutaciones.main()
