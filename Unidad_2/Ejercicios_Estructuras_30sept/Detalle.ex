defmodule Detalle do
  defstruct producto: %Producto{}, cantidad: 0

  def crear(producto, cantidad) do
    %Detalle{producto: producto, cantidad: cantidad}
  end

  # Calcular el subtotal de un detalle
  def calcular_subtotal(%Detalle{producto: producto, cantidad: cantidad}) do
    producto.precio * cantidad
  end

  # Escribir detalles en un archivo CSV, incluyendo el subtotal
  def escribir_csv(list_detalles, nombre_archivo) do
    headers = "Nombre, Precio, Cantidad, Subtotal\n"
    contenido =
      Enum.map(list_detalles,
        fn %Detalle{producto: producto, cantidad: cantidad} ->
          "#{producto.nombre}, #{producto.precio}, #{cantidad}, #{calcular_subtotal(%Detalle{producto: producto, cantidad: cantidad})}\n"
        end)
      |> Enum.join()

    File.write(nombre_archivo, headers <> contenido)
  end

  # Leer detalles desde un archivo CSV
  def leer_csv(nombre_archivo) do
    case File.read(nombre_archivo) do
      {:ok, contenido} ->
        String.split(contenido, "\n")
        |> Enum.map(fn line ->
          case String.split(line, ", ") do
            ["Nombre", "Precio", "Cantidad", "Subtotal"] -> nil
            [nombre, precio, cantidad, _subtotal] ->
              {precio_float, _} = Float.parse(precio)
              producto = %Producto{nombre: nombre, precio: precio_float}
              %Detalle{producto: producto, cantidad: String.to_integer(cantidad)}
            _ -> nil
          end
        end)
        |> Enum.filter(& &1)

      {:error, reason} ->
        IO.puts("Error al leer el archivo: #{reason}")
        []
    end
  end

 def mostrar_detalles_con_subtotal(lista_detalles) do
  Enum.each(lista_detalles, fn detalle ->
    subtotal = Detalle.calcular_subtotal(detalle)  |> Float.round(2)
    IO.puts("%Detalle{producto: %Producto{nombre: \"#{detalle.producto.nombre}\", precio: #{detalle.producto.precio}}, cantidad: #{detalle.cantidad}, subtotal: #{subtotal}}")
  end)
end
end
