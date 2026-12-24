# Palabras encadenadas

Práctica de Procesamiento del Lenguaje Natural, Grupo 3 (UPM, 2026-27).

Juego en R en el que cada palabra debe empezar por la última sílaba de la
anterior: `polo → loro → rocoso → soso`. Gana quien diga una palabra que no
se pueda continuar.

## Reglas

- Solo valen palabras del diccionario `datos/dic_es.txt`.
- Mínimo 5 letras.
- No valen nombres propios (palabras que empiezan por mayúscula).
- La división en sílabas es la que da el paquete `sylly`.
- No se puede repetir palabra en una misma cadena.

## Instalación

```r
install.packages("sylly")
library(sylly)
install.sylly.lang("es")
```

## Uso

### Funciones comunes

`fuentes/comun.R` reúne las reglas del juego: qué palabras valen, cuáles
pueden ir detrás de otra y cuándo una palabra es ganadora. Todos los programas
lo cargan, así las reglas están escritas una sola vez y son iguales para todos.

No se ejecuta solo. Para usarlo en un programa nuevo:

```r
source("fuentes/comun.R", encoding = "UTF-8")
cargar_silabas()
```

| Función | Qué hace |
|---|---|
| `limpiar(texto)` | Quita espacios y pasa a minúsculas |
| `es_valida(palabra)` | Dice si está en el diccionario |
| `siguientes(palabra, usadas)` | Palabras que pueden ir detrás, sin repetir |
| `encaja(anterior, nueva)` | Dice si una puede ir detrás de la otra |
| `es_ganadora(palabra, usadas)` | Dice si el rival se queda sin respuesta |

Ejecutar siempre desde la carpeta principal del proyecto.

### Pregunta 1: generar una cadena

Desde RStudio:

```r
source("fuentes/encadena.R", encoding = "UTF-8")
mostrar_cadena(encadenar("rocoso", 20))
```

Desde la terminal:

```
Rscript fuentes/encadena.R rocoso 20
```

El número es el máximo de palabras de la cadena. Si no se pone, son 20.

### Pruebas

```r
source("pruebas/test_datos.R", encoding = "UTF-8")
source("pruebas/test_comun.R", encoding = "UTF-8")
source("pruebas/test_encadena.R", encoding = "UTF-8")
```

### Datos

`datos/silabas.rds` ya está calculado. No hace falta ejecutar
`fuentes/preparar_datos.R`, que tarda más de dos horas y media.

## Carpetas

- `fuentes`: programas
- `datos`: diccionario y sílabas
- `pruebas`: código de las pruebas
- `resultados`: salidas y gráficas

## Equipo

Álvaro Martín Navas - @alvaromrtnnn
