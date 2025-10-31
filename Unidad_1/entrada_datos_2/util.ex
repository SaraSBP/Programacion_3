defmodule Util do

    @moduledoc """
  Utility module for displaying messages using java.
  """

  @doc """
    Displays a message using a Java dialog.
  """
  def show_message(message) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
  end

  def input(message, tipo) when tipo===:string do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", message])
    |> elem(0)
    |> String.trim()
  end


  #Recibir numero
  def input(message, tipo) when tipo===:integer do
    message
    |>input(:string)
    |>String.to_integer()
  end

  def input(message, tipo) when tipo===:float do
    message
    |>input(:string)
    |>String.to_float()
  end


  #Clausulas: misma aridad (cantidad de argumentos) pero cambia el patron de lo que recibe (String, Integer)

end
