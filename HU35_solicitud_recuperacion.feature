
# language: es

@EP04 @HU35 @funcional
Característica: HU35 - Solicitar recuperación de objeto
  Como estudiante
  Quiero solicitar la recuperación de un objeto encontrado
  Para poder reclamar una pertenencia que me corresponde

  Antecedentes:
    Dado que soy estudiante con sesión activa

  @PA-HU35-01 @CA1 @positivo
  Esquema del escenario: Solicitud exitosa de recuperación
    Dado que existe un objeto encontrado con código "<codigo>"
    Y el objeto se encuentra disponible para solicitar su recuperación
    Cuando ingreso al detalle del objeto y selecciono "Solicitar recuperación"
    Entonces se registra una solicitud de recuperación
    Y la solicitud queda vinculada a mi cuenta de estudiante
    Y el estado de la solicitud es "Pendiente"

    Ejemplos:
      | codigo  |
      | REC-101 |
      | REC-102 |
      | REC-103 |

  @PA-HU35-02 @CA2 @negativo
  Escenario: Evitar una segunda solicitud pendiente
    Dado que ya tengo una solicitud pendiente para el objeto "REC-101"
    Cuando intento solicitar nuevamente la recuperación del mismo objeto
    Entonces el sistema muestra un mensaje indicando que ya existe una solicitud pendiente
    Y no se registra una segunda solicitud
