defmodule Util do
  #mostrar mensaje
  def show_message(message) do
    message
    |> IO.puts()
  end

  #recibir imformacion
  def input(message, :string) do
    message
    |> IO.gets()
    |> String.trim()
  end

  #Recibir numero
  def input(message, :integer)do
    message
    |> input(:string)
    |> String.to_integer()
  end

  #Clausulas: misma aridad (cantidad de argumentos) pero cambia el patron de lo que recibe (String, Integer)

  def input(message, :float)do
    message
    |> input(:string)
    |> String.to_float()
  end


end
