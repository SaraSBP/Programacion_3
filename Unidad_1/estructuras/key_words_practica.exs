defmodule KeyWords do
  def main do
    ejercicio1()
    ejercicio2()
    ejercicio3()
    ejercicio4()
    ejercicio5()
  end

  def ejercicio1 do
    keyword_list = [nombre: "Iluminador", precio: 40000, stock: 10]
    IO.inspect(keyword_list, label: "Lista de productos")
  end

  def ejercicio2 do
    keyword_list = [nombre: "Camisa", precio: 40000, stock: 12]
    precio = Keyword.get(keyword_list, :precio)
    IO.inspect(precio, label: "Precio del producto")
  end

  def ejercicio3 do
    keyword_list = [nombre: "Camisa", precio: 40000, stock: 12]
    nueva_keyword_list = Keyword.put(keyword_list, :color, "Azul")
    IO.inspect(nueva_keyword_list, label: "Nueva lista con color")
  end

  def ejercicio4 do
    keyword_list = [modo: :rapido, modo: :seguro, tiempo: 15]
    modos = Keyword.get_values(keyword_list, :modo)
    IO.inspect(modos, label: "Modos disponibles")
  end

  def ejercicio5 do
    keyword_list = [usuario: "Carlos", activo: true, rol: "admin"]
    Enum.each(keyword_list, fn {clave, valor} ->
      IO.puts("#{clave}: #{valor}")
    end)
  end
end

KeyWords.main()
