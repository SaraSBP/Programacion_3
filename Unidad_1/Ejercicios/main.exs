defmodule Main do
  def main() do
    Util.input_data("Ingresa un frase:")
    |> String.upcase()
    |> Util.show_message()
  end
end

Main.main()
