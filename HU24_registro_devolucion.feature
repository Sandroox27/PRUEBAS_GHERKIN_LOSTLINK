
# language: es

@EP04 @HU24 @funcional
Característica: HU24 - Registrar devolución de objeto
  Como personal encargado
  Quiero registrar la devolución de un objeto
  Para dejar constancia de que fue entregado a su propietario

  Antecedentes:
    Dado que soy personal encargado con sesión activa
    Y existe un objeto registrado en el sistema

  @PA-HU24-01 @CA1 @positivo
  Escenario: Registrar correctamente la devolución
    Dado que existe una solicitud de recuperación aprobada
    Y se ha realizado la entrega física del objeto
    Cuando confirmo la devolución en el sistema
    Entonces el estado del objeto cambia a "Devuelto"
    Y se registra la evidencia de la entrega
    Y la evidencia queda vinculada a la solicitud correspondiente

  @PA-HU24-02 @CA2 @negativo
  Esquema del escenario: Impedir la devolución de objetos con solicitudes pendientes
    Dado que el objeto "<codigo>" tiene una solicitud con estado "Pendiente"
    Y el objeto se encuentra "En custodia"
    Cuando intento registrar la devolución
    Entonces el sistema impide confirmar la devolución
    Y el objeto conserva el estado "En custodia"

    Ejemplos:
      | codigo  |
      | REC-101 |
      | REC-102 |
      | REC-103 |
