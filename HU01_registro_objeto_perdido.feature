
# language: es

@EP01 @HU01 @funcional
Característica: HU01 - Registrar objeto perdido
  Como estudiante
  Quiero registrar un objeto perdido
  Para que la comunidad pueda identificar mi pertenencia y ayudarme a recuperarla

  Antecedentes:
    Dado que soy estudiante con sesión activa
    Y estoy en el formulario "Reportar pérdida"

  @PA-HU01-01 @CA1 @positivo
  Esquema del escenario: Registro exitoso de objetos perdidos
    Dado que ingreso la descripción "<descripcion>"
    Y selecciono la categoría "<categoria>" y la zona "<zona>"
    Cuando guardo el formulario de pérdida
    Entonces se crea un ID único para el reporte
    Y el caso aparece en "Mis reportes" con estado "Abierto"

    Ejemplos:
      | descripcion                 | categoria    | zona                   |
      | Mochila azul con llavero    | Mochilas     | Biblioteca             |
      | Laptop gris con funda negra | Electrónicos | Laboratorio de cómputo |
      | Casaca negra                | Ropa         | Cafetería              |
      | Llaves con cinta roja       | Llaves       | Pabellón A             |

  @PA-HU01-02 @CA2 @negativo
  Escenario: Registrar objeto sin descripción
    Dado que he seleccionado la categoría "Mochilas" y la zona "Biblioteca"
    Pero la descripción está vacía
    Cuando intento guardar el reporte
    Entonces se señala "Descripción" como obligatoria
    Y no se crea ningún caso
