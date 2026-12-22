library(sylly)
library(sylly.es)

# si ya esta hecho no lo repetimos, que tarda mas de 2 horas
if (file.exists("datos/silabas.rds")) {
  stop("datos/silabas.rds ya existe. Borralo si de verdad quieres rehacerlo.")
}

tam_lote    <- 10000              # palabras por lote
dir_lotes   <- "datos/lotes"      # aqui se guarda lo que va saliendo
dir.create(dir_lotes, showWarnings = FALSE)

# parte un vector de palabras y se queda con la primera y la ultima silaba
partir_silabas <- function(palabras) {
  h <- hyphen(palabras, hyph.pattern = "es", min.length = 2,
              quiet = TRUE, cache = FALSE)
  partida <- h@hyphen[["word"]]
  data.frame(
    palabra = gsub("-", "", partida),
    primera = sub("-.*$", "", partida),
    ultima  = sub("^.*-", "", partida)
  )
}

# leemos el diccionario y aplicamos las reglas del juego
dic <- readLines("datos/dic_es.txt", encoding = "UTF-8")
dic <- unique(trimws(dic))                       # fuera repetidas
dic <- dic[nchar(dic) >= 5]                      # minimo 5 letras
dic <- dic[!grepl("^[[:upper:]]", dic)]          # fuera nombres propios
cat("Palabras validas:", length(dic), "\n")

# vamos lote a lote. si se corta, al relanzarlo sigue por donde iba
lotes    <- split(dic, ceiling(seq_along(dic) / tam_lote))
ficheros <- file.path(dir_lotes, sprintf("lote_%04d.rds", seq_along(lotes)))
inicio   <- Sys.time()
hechos   <- 0

for (i in seq_along(lotes)) {
  if (file.exists(ficheros[i])) next             # este ya estaba
  saveRDS(partir_silabas(lotes[[i]]), ficheros[i])
  hechos <- hechos + 1
  mins   <- as.numeric(difftime(Sys.time(), inicio, units = "mins"))
  quedan <- sum(!file.exists(ficheros))
  cat(sprintf("Lote %d de %d | quedan unos %.0f min\n",
              i, length(lotes), mins / hechos * quedan))
}

# juntamos todo y comprobamos que no se ha perdido nada
silabas <- do.call(rbind, lapply(ficheros, readRDS))
stopifnot(nrow(silabas) == length(dic))

saveRDS(silabas, "datos/silabas.rds")
cat("Listo:", nrow(silabas), "palabras en datos/silabas.rds\n")

# ultima comprobacion: si algo falla, el script se para y avisa
stopifnot(
  !anyNA(silabas),                               # sin huecos
  !anyDuplicated(silabas$palabra)                # sin repetidas
)
print(head(silabas))
cat("Tamaño:", round(file.size("datos/silabas.rds") / 1e6, 1), "MB\n")
