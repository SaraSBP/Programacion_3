defmodule ContarLista do

  def main do
    lista = [1,2,3,4,5,6,7,8]
  end

  def lista_recursiva([h|t]) do
    1 + lista_recursiva(t)
  end

  def lista_recursiva([0]) do
    0
  end
end
