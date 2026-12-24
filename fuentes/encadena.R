# pregunta 1: dada una palabra, genera una cadena de palabras
# en RStudio:     source("fuentes/encadena.R") y luego encadenar("rocoso")
# con system():   Rscript fuentes/encadena.R rocoso 20

source("fuentes/comun.R", encoding = "UTF-8")
cargar_silabas()

# maximo: cuantas palabras como mucho, contando la primera
encadenar <- function(palabra, maximo = 20) {
  palabra <- limpiar(palabra)
  if (!es_valida(palabra)) stop("'", palabra, "' no vale para el juego")
  
  cadena <- palabra
  while (length(cadena) < maximo) {
    opciones <- siguientes(palabra, cadena)
    if (length(opciones) == 0) break                # no hay como seguir
    
    # sacamos 20 al azar y preferimos las que no cortan la cadena
    opciones <- head(sample(opciones), 20)
    buenas   <- Filter(function(p) !es_ganadora(p, cadena), opciones)
    palabra  <- c(buenas, opciones)[1]              # si no hay buenas, la que toque
    cadena   <- c(cadena, palabra)
  }
  cadena
}

mostrar_cadena <- function(cadena) {
  cat(strwrap(paste(cadena, collapse = " --> "), width = 80), sep = "\n")
  cat("Longitud:", length(cadena), "\n")
}

# esto solo corre con Rscript, no al hacer source()
if (sys.nframe() == 0) {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) == 0) stop("Uso: Rscript fuentes/encadena.R palabra [maximo]")
  maximo <- if (length(args) > 1) as.integer(args[2]) else 20
  mostrar_cadena(encadenar(args[1], maximo))
}