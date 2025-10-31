defmodule PositivoNegativo do

  def main do
    lista= [-1,-2,-3,-4,-5,-6,0,1,2,3,4,5,6,]
    calcular_positivo_negativo(lista)
    run_benchmark(lista)
  end

  def calcular_positivo_negativo(lista) do
    Enum.map(lista, fn n ->
      cond do
        n>0 -> IO.puts("#{n} el numero es positivo.")
        n<0 -> IO.puts("#{n} el numero es negativo.")
        true -> IO.puts("#{n} el numero es cero.")
      end
  end)
  end

  def run_concurrente(lista) do
    tareas=
      Enum.map(lista, fn n ->
        Task.async(fn -> calcular_positivo_negativo(n) end)
      end)

    respuestas=
      Enum.map(tareas, fn tarea ->
        Task.await(tarea)
      end)

    respuestas2 = Task.await_many(tareas)

    Enum.each(respuestas2, fn respuesta ->
      IO.puts(respuesta)
    end)

  end

  def run_benchmark(lista) do
    timeResponse= Benchmark.determinar_tiempo_ejecucion({__MODULE__, :calcular_positivo_negativo, [lista]})
    IO.puts("Tiempo de ejecucion secuencial: #{timeResponse} microsegundos")
  end
end

PositivoNegativo.main()
