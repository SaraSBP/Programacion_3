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

  def input(message, :string) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", message])
    |> elem(0)
    |> String.trim()
  end

    #Input con manejo de errores usando try-rescue
  def input(message, :integer) do
    try do
      message
      |> input(:string)
      |> String.to_integer()
    rescue
      ArgumentError ->
        show_message("Error: El valor ingresado no es un entero válido.")
      message
      |> input(:integer)
    end
  end

  def input(message, :float) do
    try do
      numero = input(message, :string)
      numero = String.replace(numero, ",", ".")
        # Si no contiene punto decimal, agregar ".0" al final
      numero =
        if not String.contains?(numero, ".") do
          numero <> ".0"
        else
        numero
        end
      String.to_float(numero)
    rescue
      ArgumentError ->
        show_message("Error: El valor ingresado no es un decimal válido.")
        input(message, :float)
    end
  end

end
