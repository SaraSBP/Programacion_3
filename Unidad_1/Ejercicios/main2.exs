defmodule Main do
  def main() do
    Util.input_data("Ingrese una la palabra:")
    |> String.length()
    |> Integer.to_string()
    |> Util.show_message()
  end
end

Main.main()

