defmodule Mapas do
  def main do
    ejercicio1()
    ejercicio2()
    ejercicio3()
    ejercicio4()
    ejercicio5()
  end

  def ejercicio1 do
    mapa = %{nombre: "Sara Sofia", edad: 18, ciudad: "Armenia - Quindío"}
    ciudad = mapa.ciudad
    IO.inspect(ciudad, label: "Ciudad")
  end

  def ejercicio2 do
    mapa = %{nombre: "Sara Sofia", edad: 18, ciudad: "Armenia - Quindío"}
    nuevo_mapa = Map.put(mapa, :profesion, "Ingeniera de Sistemas")
    IO.inspect(nuevo_mapa, label: "Mapa persona con profesion")
  end

  def ejercicio3 do
    mapa = %{nombre: "Ana", edad: 25}
    mapa_actualizado = %{mapa | edad: 26}
    IO.inspect(mapa_actualizado, label: "Mapa con edad actualizada")
  end

  def ejercicio4 do
    mapa = %{nombre: "Luis", edad: 30, ciudad: "Cali"}
    mapa_sin_ciudad = Map.delete(mapa, :ciudad)
    IO.inspect(mapa_sin_ciudad, label: "Mapa sin ciudad")
  end

  def ejercicio5 do
    mapa = %{a: 1, b: 2, c: 3}
    Enum.each(mapa, fn {clave,valor} ->
      IO.puts("#{clave}: #{valor}")
    end)
  end
end

Mapas.main()
