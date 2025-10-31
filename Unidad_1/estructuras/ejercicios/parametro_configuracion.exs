defmodule ParametroConfiguracion do
  @moduledoc """
  1. Un programa recibe configuraciones como una keyword list [modo: :rapido, intentos: 3, usuario: "admin"].
  2. Agregar una clave :activo con valor true.
  3. Convertir la keyword list en un mapa.
  4. Verificar con Map.has_key?/2 si existe la clave :usuario.
  5. Usar Enum.each/2 para imprimir las claves y valores del mapa final.
  """

  def main do
    registro = crear_configuracion()
    lista_actualizada = agregar_clave_activo(registro)
    mapa_config = convertir_a_mapa(lista_actualizada)
    verificar_clave_usuario(mapa_config)
    imprimir_claves_valores(mapa_config)
  end

  def crear_configuracion do
    kw_list_config = [modo: :rapido, intentos: 3, usuario: "admin"]
    IO.inspect(kw_list_config, label: "Configuración inicial (keyword list)")
    kw_list_config
  end

  def agregar_clave_activo(kw_list_config) do
    kw_list_actualizada = Keyword.put(kw_list_config, :activo, true)
    IO.inspect(kw_list_actualizada, label: "Configuración con clave :activo")
    kw_list_actualizada
  end

  def convertir_a_mapa(kw_list_config) do
    mapa_config = Enum.into(kw_list_config, %{})
    IO.inspect(mapa_config, label: "Configuración en mapa")
    mapa_config
  end

  def verificar_clave_usuario(mapa_config) do
    tiene_usuario? = Map.has_key?(mapa_config, :usuario)
    IO.puts("¿Existe la clave :usuario? #{tiene_usuario?}")
    tiene_usuario?
  end

  def imprimir_claves_valores(mapa_config) do
    Enum.each(mapa_config, fn {clave, valor} ->
      IO.puts("#{clave}: #{valor}")
    end)
  end
end

ParametroConfiguracion.main()

