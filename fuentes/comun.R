# reglas del juego, las usan todos los programas
# para usarlo: source("fuentes/comun.R") y luego cargar_silabas()

juego <- new.env()    # aqui dentro guardamos el diccionario ya cargado

# deja el diccionario listo para buscar rapido
preparar_indice <- function(silabas) {
  # silaba -> palabras que empiezan por ella
  juego$por_primera <- split(silabas$palabra, silabas$primera)
  # palabra -> su ultima silaba (tabla hash, para no recorrer todo cada vez)
  juego$ultima <- list2env(setNames(as.list(silabas$ultima), silabas$palabra))
}

cargar_silabas <- function(ruta = "datos/silabas.rds") {
  preparar_indice(readRDS(ruta))
}

# "  ROCOSO " -> "rocoso"
limpiar <- function(texto) tolower(trimws(texto))

# esta en el diccionario?
es_valida <- function(palabra) {
  nchar(palabra) >= 5 && exists(palabra, envir = juego$ultima, inherits = FALSE)
}

# palabras que pueden ir detras, quitando las que ya han salido
siguientes <- function(palabra, usadas = c()) {
  silaba <- juego$ultima[[palabra]]
  setdiff(juego$por_primera[[silaba]], c(usadas, palabra))
}

# puede ir "nueva" justo detras de "anterior"?
encaja <- function(anterior, nueva) nueva %in% siguientes(anterior)

# gana si el rival no tiene como seguir
es_ganadora <- function(palabra, usadas = c()) {
  length(siguientes(palabra, usadas)) == 0
}

