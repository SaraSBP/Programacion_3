defmodule EnumPractica do
    def main do
        ejercicio1()
        ejercicio2()
        ejercicio3()
        ejercicio4()
        ejercicio5()
    end

    def ejercicio1 do
        Enum.each([1,2,3,4,5], fn x -> IO.puts(x) end)
    end

    def ejercicio2 do
      dobles = Enum.map([1,2,3,4], fn x -> x * 2 end)
      IO.inspect(dobles, label: "Dobles")
    end

    def ejercicio3 do
      num_pares = Enum.filter([5,6,7,8,9,10], fn x -> rem(x, 2)==0 end)
      IO.inspect(num_pares, label: "Números pares")
    end

    def ejercicio4 do
      suma = Enum.reduce([10,20,30], &+/2)
      IO.puts("Suma: #{suma}")
    end

    def ejercicio5 do
      personas = [
        %{nombre: "Ana", edad: 20},
        %{nombre: "Juan", edad: 25},
        %{nombre: "Luis", edad: 20}
      ]
      personas_agrupadas = Enum.group_by(personas, fn persona -> persona.edad end)
      IO.inspect(personas_agrupadas, label: "Personas agrupadas por edad")
    end
end

EnumPractica.main()
