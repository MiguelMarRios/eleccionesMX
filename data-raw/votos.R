# Tabla limpia de los resultados del INE (federales 1991-2024 y locales 2015-2023) por municipio.
v <- read.csv("votos.csv", colClasses = c(cvegeo = "character"), na.strings = c("", "NA"))
for (k in names(v)[4:15]) v[[k]] <- as.integer(v[[k]])
votos_municipio <- v
save(votos_municipio, file = "../data/votos_municipio.rda", compress = "xz")
