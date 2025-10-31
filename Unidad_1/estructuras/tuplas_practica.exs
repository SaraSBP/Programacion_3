defmodule Tuplas do
  def main do
    #Nom implementa nada de Enum
    ejercicio1()
    ejercicio2()
    IO.inspect(ejercicio3(10,2))
    ejercicio4()
    ejercicio5()
  end

  def ejercicio1 do
    tupla = {18, "Sara Sofia", :mujer}
    segundo = elem(tupla,1)
    IO.puts("El segundo elemento de la tupla es: #{segundo}")
  end

  def ejercicio2 do
    tupla = {:ok, "Exitoso", 200}
    tupla_modificada = put_elem(tupla, 2, 404)
    IO.inspect(tupla_modificada, label: "Tupla modificada")
  end

def ejercicio3(num1, num2) do
  case num2 do
    0 ->
      {:error, "División por cero no permitida"}
    _ ->
      {:ok, num1 / num2}
  end
end

def ejercicio4 do
  {:usuario, nombre ,edad}={:usuario, "Ana", 25}
  IO.puts("Nombre: #{nombre}")
  IO.puts("Edad: #{edad}")
end

def ejercicio5 do
  tupla ={:a, :b, :c}
  lista = Tuple.to_list(tupla)
  Enum.each(lista, fn x -> IO.puts(x) end)
end

end

Tuplas.main()
