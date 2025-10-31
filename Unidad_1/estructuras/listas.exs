list = ["Jhan", 14, :ok]
list
[:ingeniero | list]

list2 = [:ingeniero | list] #se agrega a lista 2
list2 = list2 ++ [2024]

[head | tail]= list2

head #primer elemento
tail #segundo elemento


[head | [head2 | tail]]


[a,b,c]=list2

list2 --list #remueve los elementos de list en list2

Enum.at(list2,3) #accede al elemento en la posicion 3
Enum.at(list2, 6, nil)#accede al elemento en la posicion 6, si no existe devuelve nil


tupla = {:ok, "mensaje", 200}

elem(tupla,2) #accede al elemento en la posicion 2 de la tupla (200)

tupla = put_elem(tupla, 0, :error) #cambia el elemento en la posicion 0 de la tupla a :error
