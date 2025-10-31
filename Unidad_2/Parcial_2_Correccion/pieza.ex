defmodule Pieza do

  #Punto 1
  # A. Definir estructura pieza y una funcion que lea el archivo.
  defstruct codigo: "", nombre: "", valor: 0, unidad: "", stock: 0

  def leer_csv(nombre_archivo) do
    case File.read(nombre_archivo) do
      {:ok, contenido} ->
        String.split(contenido, "\n", trim: true)
        |> Enum.map(fn linea ->
          case String.split(linea, ",") |> Enum.map(&String.trim/1) do
            ["codigo", "nombre", "valor", "unidad", "stock"] -> nil
            [codigo, nombre, valor, unidad, stock] ->
              %Pieza{
                codigo: codigo,
                nombre: nombre,
                valor: String.to_integer(valor),
                unidad: unidad,
                stock: String.to_integer(stock)
              }
            _ -> nil
          end
        end)
        |> Enum.filter(& &1)

      {:error, reason} ->
        IO.puts("Error al leer el archivo: #{reason}")
        []
    end
  end

  # B. Contar recursivamente cuantas piezas tienen stock < t, dado un umbral t
  def contar_piezas_stock([], t) do
    0
  end

  def contar_piezas_stock([head|tail], t) do
    stock = head.stock
    if stock < t do
      1 + contar_piezas_stock(tail, t)
    else
      contar_piezas_stock(tail, t)
    end
  end

  #Punto 4
  #Eliminar duplicados por código de la lista de  piezas preservando el primer orden de aparicion. Recurivo sin enum.

  def eliminar_duplicados([])do
    []
  end

  def eliminar_duplicados([head|tail]) do
    codigo = head.codigo
    tail = eliminar_duplicados(tail)
    if codigo in tail do
      tail
    else
      [codigo| tail]
    end
  end
end
