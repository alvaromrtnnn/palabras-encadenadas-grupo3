# comprueba que silabas.rds cumple las reglas del juego
s <- readRDS("datos/silabas.rds")

stopifnot(
  !anyNA(s),                               # sin huecos
  !anyDuplicated(s$palabra),               # sin repetidas
  all(nchar(s$palabra) >= 5),              # minimo 5 letras
  !any(grepl("^[[:upper:]]", s$palabra)),  # sin nombres propios
  all(startsWith(s$palabra, s$primera)),   # la primera silaba es el principio
  all(endsWith(s$palabra, s$ultima))       # y la ultima, el final
)

cat("test_datos: todo bien,", nrow(s), "palabras\n")
