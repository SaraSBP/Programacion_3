defmodule Recursividad do

  def main do
    matryoshka_recursiva(5)
  end

  #Funcion con mismo nombre misma ardidad pero diferente patrón
  #Caso base (solución mas simple)
  #LLamado recursivo
  def matryoshka_recursiva(0) do
    #Caso base
    IO.puts("No hay mas muñecas para abrir.")
  end

  #Se puede restinguir con guardas
  def matryoshka_recursividad(n) do
    IO.puts("Abriendo muñeca número #{n}.") #Empieza por este llamado interno
    matryoshka_recursiva(n-1) #Llamado recursivo (ir disminuyendo la cantidad n), se vanza para llegar al caso base
    IO.puts("Cerrando muñeca número #{n}.") #sigue con este despues del llamado recursivo
  end

end

Recursividad.main()
