defmodule Test do

  def run_tests do
    Util.mostrar_mensaje("Testing Util module")
  end

  def pedir_info do
    Util.pedir_informacion()
    |> IO.puts()
  end

end

Test.run_tests()
Test.pedir_info()
