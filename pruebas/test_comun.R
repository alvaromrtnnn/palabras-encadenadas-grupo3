# pruebas de comun.R. si algo falla, se para y dice donde
source("fuentes/comun.R", encoding = "UTF-8")

# 1) diccionario de juguete, para saber seguro que tiene que salir
preparar_indice(data.frame(
  palabra = c("casado", "domar", "dorada", "sososo", "margen"),
  primera = c("ca",     "do",    "do",     "so",     "mar"),
  ultima  = c("do",     "mar",   "da",     "so",     "gen")
))
stopifnot(
  es_valida("casado"), !es_valida("inventada"), !es_valida(""),
  encaja("casado", "domar"), !encaja("domar", "casado"),
  setequal(siguientes("casado"), c("domar", "dorada")),
  siguientes("casado", usadas = "domar") == "dorada",
  es_ganadora("dorada"), !es_ganadora("casado"),
  es_ganadora("sososo"),                                # no puede seguirse a si misma
  es_ganadora("casado", usadas = c("domar", "dorada")), # ya se han gastado las dos
  limpiar("  CaSaDo ") == "casado"
)

# 2) diccionario de verdad
cargar_silabas()
stopifnot(
  es_valida("rocoso"), !es_valida("Madrid"), !es_valida("sol"),
  es_ganadora("codorniz"), es_ganadora("flexo"), es_ganadora("malandr\u00edn"),
  !es_ganadora("rocoso")
)

cat("test_comun: todo bien\n")
