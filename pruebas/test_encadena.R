# pruebas de encadena.R. si algo falla, se para y dice donde
source("fuentes/encadena.R", encoding = "UTF-8")

# 1) 30 cadenas desde palabras al azar
set.seed(123)
for (inicio in sample(unlist(juego$por_primera), 30)) {
  cadena <- encadenar(inicio, 15)
  n      <- length(cadena)
  stopifnot(
    cadena[1] == inicio,
    !anyDuplicated(cadena),                                   # sin repetir
    all(unlist(mapply(encaja, cadena[-n], cadena[-1]))),       # cada una encaja con la siguiente
    n == 15 || es_ganadora(cadena[n], cadena)                 # llega al maximo o no podia seguir
  )
}

# 2) casos concretos
da_error <- function(expr) inherits(try(expr, silent = TRUE), "try-error")
stopifnot(
  encadenar("flexo") == "flexo",          # ganadora: no puede seguir
  encadenar(" ROCOSO ", 1) == "rocoso",   # limpia lo que se escribe
  da_error(encadenar("asdfgh")),          # no existe
  da_error(encadenar("sol"))              # muy corta
)

cat("test_encadena: todo bien\n")