
# language: es

@HU44 @no_funcional @usabilidad
Característica: HU44 - Facilidad de uso del sistema
  Como usuario
  Quiero utilizar una interfaz clara y comprensible
  Para realizar mis operaciones de manera sencilla

  Antecedentes:
    Dado que he iniciado sesión en el sistema

  @PA-HU44-01 @CA1 @positivo
  Esquema del escenario: Mostrar instrucciones claras en los formularios
    Dado que ingreso al formulario "<nombre_formulario>"
    Cuando visualizo sus campos
    Entonces se muestran nombres comprensibles para los campos
    Y se identifican los campos obligatorios

    Ejemplos:
      | nombre_formulario       |
      | Reportar pérdida        |
      | Solicitar recuperación  |

  @PA-HU44-02 @CA2 @negativo
  Esquema del escenario: Mostrar mensajes cuando falta información
    Dado que ingreso al formulario "<nombre_formulario>"
    Y dejo vacío el campo obligatorio "<campo>"
    Cuando intento guardar el formulario
    Entonces el sistema muestra un mensaje indicando que "<campo>" es obligatorio
    Y permite corregir la información ingresada

    Ejemplos:
      | nombre_formulario | campo       |
      | Reportar pérdida  | Descripción |
      | Solicitar recuperación | Motivo  |
