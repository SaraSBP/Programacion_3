defmodule Main do
    def main do
        #Util.input("ingrese su edad: ", :integer)
        #|>condicion_if()

        #Util.input("Ingrese la contraseña: ", :string)
        #|>condicion_unless()

        #Util.input("Ingrese un número:", :integer)
        #|>condicion2_if()

        #Util.input("Ingrese el monto a retirar:", :integer)
        #|>condicion3_if()

        #Util.input("Ingrese un número:", :integer)
        #|>condicion2_unless()

        #Util.input("Ingrese el estado de su entrega (Activo / Inactivo): ", :string)
        #|>condicion3_unless()

        #Util.input("Ingrese una nota (0 a 5):", :float)
        #|>condicion_cond()

        #Util.input("Ingrese la temperatura actual: ", :float)
        #|>condicion2_cond()

        #Util.input("Ingrese el nivel del enimigo derrotado :", :integer)
        #|>condicion3_cond()

        #Util.input("Ingrese una letra :", :string)
        #|>condicion_case()

        #Util.input("Ingrese para la división un número 1 y un número 2 separados por coma (ej: 10,2):", {:tuple, :integer})
        #|> condicion2_case()

        Util.input("Ingrese el código triage (rojo, amarillo, verde): ", :string)
        |> condicion3_case()

        #Util.input("Ingrese las coodernadas x, y separadas por como (ej: 0,0): ", {:tuple,:integer})
        #|> condicion4_case()
    end

    #Un prog que reciba la edad de una persona y muestre si es mayor de edad (18 años o más) o no. (if)

    def condicion_if(edad) do
        if edad > 17 do
            Util.show_message("La persona es mayor de edad.")
        else
            Util.show_message("La persona No es mayor de edad.")
        end
    end

    #Un programa que reciba un número e indique si es positivo. (if)

    def condicion2_if(numero) do
        if numero > 0 do
            Util.show_message("El número es positivo ")
        else
            if numero < 0 do
            Util.show_message("El número es negativo")
                else
                Util.show_message("El número es cero")
            end
        end
    end

    #Un programa que reciba un monto a retirar y verifique si el saldo (100,000) es suficiente para realizar el retiro. (if)
    def condicion3_if(retiro)do
      saldo=100000
      if saldo>=retiro do
        nuevo_saldo=saldo-retiro
        Util.show_message("Retiro aprobado, tu nuevo saldo es #{nuevo_saldo}. ")
      else
        Util.show_message("Fondos insuficientes. ")
      end
    end

    #Un prog que reciba una contraseña y muestre un mensaje de error a menos que la contraseña sea "1234". (unless)

    def condicion_unless(pass) do
        unless(pass==="1234") do
            Util.show_message("ERROR")
        else
            Util.show_message("correcto")

        end
    end

    #Un programa que reciba un número y muestre "El número no es cero" a menos que sea exactamente 0. (unless)

    def condicion2_unless(numero) do
        unless(numero===0) do
            Util.show_message("El número no es cero")
        else
            Util.show_message("El número es cero")
        end
    end

    #Un programa que reciba el estado de un pedido (Activo/Inactivo) y muestre
    #"Nuevo pedido asignado" a menos que el estado sea "Activo". (unless)
    def condicion3_unless(estado_pedido) do
        unless(estado_pedido==="Activo")do
          Util.show_message("Nuevo pedido asignado.")
        else
          Util.show_message("No puede tomar un nuevo pedido hasta entregar el actual.")
        end
    end


   #Un programa que reciba una nota (0 a 5) y muestre: (cond)
   #"Excelente" si es mayor o igual a 4.5.
   #"Aprobado" si está entre 3.0 y 4.4.
   #"Reprobado" si es menor a 3.0.

    def condicion_cond(nota) do
        cond do
            nota >= 4.5 ->
                Util.show_message("Excelente")
                Util.show_message("La mejor nota")
            nota >= 3.0 -> Util.show_message("Aprobado")
            nota < 3.0 -> Util.show_message("Reprobado")
            true -> Util.show_message("Nota inválida")
        end
    end

    #Un programa que reciba la temperatura actual y muestre: (cond)
    #"Frío" si es menor a 15 grados.
    #"Templado" si está entre 15 y 25 grados.
    #"Caluroso" si es mayor a 25 grados.
    def condicion2_cond(temperatura)do
        cond do
          temperatura < 15 -> Util.show_message("Frio.")
          temperatura >= 15 and temperatura <= 25 -> Util.show_message("Templado.")
          temperatura > 25 -> Util.show_message("Caluroso.")
          true -> Util.show_message("Temperatura inválida.")
        end
    end


    #Un programa que reciba el nivel de un enemigo derrotado y muestre: (cond)
    #"Ganaste 10 puntos" si el nivel es menor a 3.
    #"Ganaste 20 puntos" si el nivel está entre 3 y 6.
    #"Ganaste 50 puntos" si el nivel es mayor a 6.
    def condicion3_cond(nivel_enemigo)do
      cond do
        nivel_enemigo <3 and nivel_enemigo <0 -> Util.show_message("Ganaste 10 puntos.")
        nivel_enemigo >=3 and nivel_enemigo <= 6 -> Util.show_message("Ganaste 20 puntos.")
        nivel_enemigo >6 -> Util.show_message("Ganaste 50 puntos.")
        true -> Util.show_message("Nivel inválido.")
      end
    end

    #Un programa que lea un carácter y muestre si es una vocal ("a", "e", "i", "o", "u") o una consonante. (case)

    def condicion_case(char) do
        case char do
            {"a", :char} -> Util.show_message("Vocal")
            "a" -> Util.show_message("Vocal")
            "e" -> Util.show_message("Vocal")
            "i" -> Util.show_message("Vocal")
            "o" -> Util.show_message("Vocal")
            "u" -> Util.show_message("Vocal")
            _ -> Util.show_message("Consonante")
        end
    end

 #Escribe un programa que realice una división segura entre dos números. (case)
  #Si el divisor es 0, debe devolver un error.
  #Si la división es exacta (sin residuo), mostrar el cociente.
  #Si no es exacta, mostrar cociente y residuo.

  def condicion2_case({numero1,numero2}) do
    case {numero1,numero2} do
        {_, 0} -> Util.show_message("ERROR")
        {numero1,numero2} when rem(numero1,numero2) == 0 ->
          cociente = div(numero1,numero2)
          Util.show_message("Cociente: #{cociente}")
        {numero1,numero2} when rem(numero1,numero2) != 0 ->
          cociente= div(numero1,numero2)
          residuo= rem(numero1,numero2)
          Util.show_message("Cociente: #{cociente}, Residuo: #{residuo}")
        _ -> Util.show_message("Entrada inválida")
      end
  end

  #En un sistema de atención médica, se recibe un código de triage que clasifica a los pacientes:
  #:rojo → Atención inmediata.
  #:amarillo → Atención en menos de 30 minutos.
  #:verde → Atención en sala general.
  #Cualquier otro valor → “Código no válido”.

  def condicion3_case(codigo)do
    case codigo do
      "rojo" -> Util.show_message("Atención inmediata.")
      "amarillo" -> Util.show_message("Atención en menos de 30 minutos.")
      "verde" -> Util.show_message("Atención en sala general.")
      _ -> Util.show_message("Código no válido.")
    end
  end

  #Un punto en un plano cartesiano se representa como una tupla {x, y}.
  #Si el punto está en el origen (0, 0) mostrar “Está en el origen”.
  #Si está sobre los ejes X o Y, indicar en cuál eje.
  #En cualquier otro caso, mostrar “Está en el plano”.

  def condicion4_case({x,y})do
    case {x,y} do
      {0,0} -> Util.show_message("Está en el origen.")
      {_,0} -> Util.show_message("Está sobre el eje X.")
      {0,_} -> Util.show_message("Está sobre el eje Y.")
      _ -> Util.show_message("Está en el plano.")
    end
  end

end

Main.main()
