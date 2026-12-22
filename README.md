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


## Carpetas

- `fuentes`: programas
- `datos`: diccionario y sílabas
- `pruebas`: código de las pruebas
- `resultados`: salidas y gráficas

## Equipo

Álvaro Martín Navas - @alvaromrtnnn
