
# language: es

@HU43 @no_funcional @disponibilidad
Característica: HU43 - Disponibilidad del sistema
  Como usuario
  Quiero acceder al sistema cuando lo necesite
  Para consultar y gestionar los objetos perdidos y encontrados

  @PA-HU43-01 @CA1 @positivo
  Escenario: Acceder a la plataforma cuando está operativa
    Dado que el sistema se encuentra operativo
    Cuando ingreso a la plataforma
    Entonces se muestra la pantalla principal
    Y puedo acceder a las opciones habilitadas para mi usuario

  @PA-HU43-02 @CA2 @negativo
  Esquema del escenario: Informar cuando el servicio no está disponible
    Dado que el sistema se encuentra "<estado_servicio>"
    Cuando intento ingresar a la plataforma
    Entonces el sistema muestra "<mensaje>"

    Ejemplos:
      | estado_servicio | mensaje                                      |
      | no disponible   | El servicio no está disponible temporalmente |
      | mantenimiento   | El sistema se encuentra en mantenimiento      |
