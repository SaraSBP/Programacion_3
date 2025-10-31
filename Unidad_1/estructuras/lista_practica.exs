defmodule Listas do

  def main do
    ejercicio1()
    ejercicio2()
    ejercicio3()
    ejercicio4([1, 2, 3, 4, 5])
    ejercicio5()
    ejercicio5_2()
  end

  def ejercicio1 do
    lista = ["Medellin", "Bogota", "Cali", "Barranquilla", "Cartagena"]

    [head | tail] = lista

    IO.puts("Cabeza: #{head}")
    IO.inspect(tail, label: "Cola")
  end

  def ejercicio2 do
    lista= [1,2,3] ++ [4,5,6]
    IO.inspect(lista, label: "Listas concatenadas")
  end

  def ejercicio3 do
    lista=[10,20,30,40,50]
    lista= lista -- [20, 50]
    IO.inspect(lista, label: "Resta de listas")
  end

  #Escribir una función que reciba una lista de números y devuelva una nueva lista con
  #todos los valores multiplicados por 3.
  def ejercicio4(lista) do
    lista_multiplicada = Enum.map(lista, fn x -> x*3 end)
    IO.inspect(lista_multiplicada, label: "Lista multiplicada por 3")
  end

  def ejercicio5 do
    [a, b, c] = [100,200,300]
    IO.puts("a = #{a}")
    IO.puts("b = #{b}")
    IO.puts("c = #{c}")
  end

  def ejercicio5_2 do
    [a | resto] = [100, 200, 300]
    IO.puts(a)
    IO.inspect(resto, label: "Resto de la lista")
  end

end

Listas.main()
