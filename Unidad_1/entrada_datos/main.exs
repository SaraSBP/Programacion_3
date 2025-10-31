defmodule Main do
  def main do
    pedir_texto()
    pedir_numero()
    pedir_decimal()
  end

  def pedir_texto() do
    "Ingrese su nombre: "
    |> Util.input(:string) #Aridad uno porque recibe un parametro
    |> Util.show_message()
  end

  def pedir_numero() do
    x= Util.input("Ingrese un número: ", :integer )
    "El número ingresado es entero : #{is_integer(x)}" #Interpolación
    |> Util.show_message()
  end

  def pedir_decimal() do
    x= Util.input("Ingrese un número: ", :float )
    "El número ingresado es decimal : #{is_float(x)}" #Interpolación
    |> Util.show_message()
  end


end

Main.main()
