
# language: es

@HU42 @no_funcional @seguridad
Característica: HU42 - Seguridad y control de acceso
  Como usuario del sistema
  Quiero que mis operaciones estén protegidas
  Para evitar accesos no autorizados a la información

  Antecedentes:
    Dado que el sistema solicita autenticación para acceder a las funciones privadas

  @PA-HU42-01 @CA1 @positivo
  Esquema del escenario: Permitir el acceso según el tipo de usuario
    Dado que he iniciado sesión como "<tipo_usuario>"
    Cuando intento acceder a la función "<funcion>"
    Entonces el sistema "<resultado>"

    Ejemplos:
      | tipo_usuario | funcion                  | resultado             |
      | Estudiante   | Registrar objeto perdido | permite el acceso     |
      | Encargado    | Gestionar devoluciones   | permite el acceso     |

  @PA-HU42-02 @CA2 @negativo
  Esquema del escenario: Impedir accesos no autorizados
    Dado que he iniciado sesión como "<tipo_usuario>"
    Cuando intento acceder a la función "<funcion>"
    Entonces el sistema deniega el acceso
    Y mantiene protegida la información de dicha función

    Ejemplos:
      | tipo_usuario | funcion                |
      | Estudiante   | Gestionar devoluciones |
      | Visitante    | Registrar objeto perdido |
