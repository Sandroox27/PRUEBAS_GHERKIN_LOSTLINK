
# language: es

@HU41 @no_funcional @rendimiento
Característica: HU41 - Rendimiento del sistema
  Como usuario
  Quiero que el sistema responda en un tiempo adecuado
  Para realizar mis operaciones sin demoras excesivas

  Antecedentes:
    Dado que el sistema se encuentra disponible
    Y tengo una sesión activa

  @PA-HU41-01 @CA1 @positivo
  Esquema del escenario: Consultar el catálogo dentro del tiempo establecido
    Dado que el catálogo contiene "<cantidad>" registros de objetos
    Cuando ingreso al catálogo de objetos encontrados
    Entonces el sistema muestra los resultados
    Y la consulta se completa en un máximo de 3 segundos

    Ejemplos:
      | cantidad |
      | 10       |
      | 50       |
      | 100      |
      | 500      |

  @PA-HU41-02 @CA2 @negativo
  Escenario: Informar cuando se supera el tiempo de respuesta
    Dado que el catálogo tarda más de 3 segundos en responder
    Cuando solicito visualizar los objetos encontrados
    Entonces se identifica que el tiempo de respuesta supera el límite establecido
    Y el sistema informa que la consulta continúa procesándose
