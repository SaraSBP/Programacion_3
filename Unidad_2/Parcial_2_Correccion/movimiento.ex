defmodule Movimiento do

  #Punto 2
  # B. Definir estructura movimiento
  defstruct codigo: "", tipo: "", cantidad: 0, fecha: ""

  # A. Aplicar movimientos al stock de cada pieza generando una nueva lista de piezasa ctualizada.
  def aplicar_movimientos(piezas, movimientos) do
  Enum.map(piezas, fn pieza ->
    movimientos_pieza = Enum.filter(movimientos, fn movimiento -> movimiento.codigo == pieza.codigo end)
    nuevo_stock = actualizar_stock_pieza(pieza.stock, movimientos_pieza)
    %{pieza | stock: nuevo_stock}
   end)
  end

  defp actualizar_stock_pieza(stock, []) do
    stock
  end

  defp actualizar_stock_pieza(stock, [head|tail]) do
    tipo= head.tipo
    cantidad= head.cantidad
    nuevo_stock =
      case tipo do
        "ENTRADA" -> stock + cantidad
        "SALIDA" -> stock - cantidad
        _ -> stock
      end
    actualizar_stock_pieza(nuevo_stock, tail)
  end

  # B. Persitir el inventario actualizado como csv.
  def escribir_csv(piezas, nombre_archivo) do
    headers = "codigo,nombre,valor,unidad,stock\n"

    contenido = Enum.map(piezas, fn %Pieza{codigo: codigo, nombre: nombre, valor: valor, unidad: unidad, stock: stock} ->
      "#{codigo},#{nombre},#{valor},#{unidad},#{stock}\n" end)
    |> Enum.join()
    File.write(nombre_archivo, headers <> contenido)
  end


  # Punto 3
  # Recursivamente contar la cantidad total de unidades movidas en un rango de fechas dado.

  def sumar_movimientos_en_rango([], fecha_inicio, fecha_fin)do
    0
  end

  def sumar_movimientos_en_rango([head|tail],fecha_inicio,fecha_fin) do
    fecha = head.fecha
    cantidad = head.cantidad
    if fecha >= fecha_inicio and fecha <= fecha_fin do
      cantidad + sumar_movimientos_en_rango(tail, fecha_inicio, fecha_fin)
    else
      sumar_movimientos_en_rango(tail, fecha_inicio, fecha_fin)
    end
  end



  #Leer los movimientos
  def leer_csv(nombre_archivo) do
    case File.read(nombre_archivo) do
      {:ok, contenido} ->
        String.split(contenido, "\n", trim: true)
        |> Enum.map(fn linea ->
          case String.split(linea, ",") |> Enum.map(&String.trim/1) do
            ["codigo", "tipo", "cantidad", "fecha"] -> nil
            [codigo, tipo, cantidad, fecha] ->
              %Movimiento{
                codigo: codigo,
                tipo: tipo,
                cantidad: String.to_integer(cantidad),
                fecha: fecha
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
end
