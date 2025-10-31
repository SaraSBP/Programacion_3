defmodule Recursividad do

  def main do
    matryoshka_recursiva(5)
  end

  #Caso base (solución mas simple)
  #LLamado recursivo
  def matryoshka_recursiva(n) do
    if n == 0 do #Caso base
      #codigo
      IO.puts("No hay mas muñecas para abrir.")
    else
      IO.puts("Abriendo muñeca número #{n}.") #Empieza por este llamado interno
      matryoshka_recursiva(n-1) #Llamado recursivo (ir disminuyendo la cantidad n), se vanza para llegar al caso base
      IO.puts("Cerrando muñeca número #{n}.") #sigue con este despues del llamado recursivo

    end
  end

end

Recursividad.main()
