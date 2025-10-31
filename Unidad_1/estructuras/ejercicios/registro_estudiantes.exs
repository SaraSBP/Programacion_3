defmodule RegistroEstudiantes do
  @moduledoc """
  1. Representar a los estudiantes de un curso en una lista de tuplas de la forma {"Nombre", edad, nota}.
  2. Usar Enum.filter/2 para obtener los estudiantes con nota mayor o igual a 3.0.
  3. Convertir la lista de tuplas en una lista de mapas con claves :nombre, :edad, :nota.
  4. Agrupar a los estudiantes por rango de edad usando Enum.group_by/2 (menores de 20, entre 20 y 25, mayores de 25).
  """

  def main do
    estudiantes = registro_estudiantes()
    aprobados = estudiantes_aprobados(estudiantes)
    estudiantes_mapas = convertir_a_mapas(estudiantes)
    agrupar_por_edad(estudiantes)
    agrupar_por_edad_mapas(estudiantes_mapas)
  end

  def registro_estudiantes do
    estudiantes = [
      {"Sara Sofia", 19, 4.8},
      {"Juliana", 18, 4.7},
      {"Camila", 21, 3.5},
      {"Valentina", 22, 2.8},
      {"Laura", 23, 4.2},
      {"Daniela", 26, 3.9},
      {"Andres", 27, 4.0},
      {"Juan", 28, 2.5}
    ]
    IO.inspect(estudiantes, label: "Lista de estudiantes")
    estudiantes
  end

  def estudiantes_aprobados(estudiantes) do
    aprobados = Enum.filter(estudiantes, fn {_nombre, _edad, nota} -> nota >= 3.0 end)
    IO.inspect(aprobados, label: "Estudiantes aprobados")
    aprobados
  end

    def estudiantes_aprobados(estudiantes) do
    aprobados = Enum.filter(estudiantes, fn estudiante -> elem(estudiante, 2) >= 3.0 end)
     IO.inspect(aprobados, label: "Estudiantes aprobados")
    aprobados
  end

  def convertir_a_mapas(estudiantes) do
    estudiantes_mapas =
      Enum.map(estudiantes, fn {nombre, edad, nota} ->
        %{nombre: nombre, edad: edad, nota: nota}
      end)

    IO.inspect(estudiantes_mapas, label: "Estudiantes en mapas")
    estudiantes_mapas
  end

    def agrupar_por_edad(estudiantes) do
    agrupados =
      Enum.group_by(estudiantes, fn {_nombres, edad, _nota} ->
        cond do
          edad < 20 -> "Menores de 20"
          edad >= 20 and edad <= 25 -> "Entre 20 y 25"
          edad > 25 -> "Mayores de 25"
        end
      end)

    IO.inspect(agrupados, label: "Estudiantes agrupados por edad (tuplas)")
    agrupados
  end

  def agrupar_por_edad(estudiantes) do
    agrupados =
      Enum.group_by(estudiantes, fn estudiante ->
        edad = elem(estudiante, 1)
        cond do
          edad < 20 -> "Menores de 20"
          edad >= 20 and edad <= 25 -> "Entre 20 y 25"
          edad > 25 -> "Mayores de 25"
        end
      end)

    IO.inspect(agrupados, label: "Estudiantes agrupados por edad (tuplas)")
    agrupados
  end



  def agrupar_por_edad_mapas(estudiantes_mapas) do
    agrupados =
      Enum.group_by(estudiantes_mapas, fn %{edad: edad} ->
        cond do
          edad < 20 -> "Menores de 20"
          edad >= 20 and edad <= 25 -> "Entre 20 y 25"
          edad > 25 -> "Mayores de 25"
        end
      end)

    IO.inspect(agrupados, label: "Estudiantes agrupados por edad (mapas)")
    agrupados
  end

end

RegistroEstudiantes.main()
