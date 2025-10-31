defmodule Main6 do
 @moduledoc"""
Cálculo del Costo de Envío de un Paquete
Una empresa de envíos necesita calcular el costo de enviar un paquete. Se solicita:
1. Ingresar el nombre del cliente (texto).
2. Ingresar el peso del paquete en kg (real).
3. Ingresar el tipo de envío (Económico, Express, Internacional).
4. Aplicar la siguiente tarifa:
○ Económico: $5,000 por kg.
○ Express: $8,000 por kg.
○ Internacional:
■ Si el peso es ≤5 kg, se cobra $15,000 por kg.
■ Si el peso es >5 kg, se cobra $12,000 por kg.
5. Usar if, cond y case con pattern matching en la solución.
6. Retornar una tupla con {cliente, peso, tipo_envio, costo_total}.
 """

 def ejercicio6 do
  nombre= Util.input("Ingresa tu nombre:", :string)
  peso_paquete= Util.input("Ingresa el peso del paquete en kg:", :float)
  tipo_envio= Util.input("Ingresa el tipo de envío (Económico, Express, Internacional):", :string)
  |> String.downcase()
  costo_total= calcular_costo_envio(tipo_envio, peso_paquete)
 end
end
