tupla = {:ok, "mensaje", 200}

elem(tupla,2) #accede al elemento en la posicion 2 de la tupla (200)

tupla = put_elem(tupla, 0, :error) #cambia el elemento en la posicion 0 de la tupla a :error


#patermaching para concordar la tupla con este patron

{type, message, code} = tupla #desestructura la tupla en variables
