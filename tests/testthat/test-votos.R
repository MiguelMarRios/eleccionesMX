test_that("las sumas nacionales son las del INE", {
  d <- obtener_votos("presidencia", 2024, nivel = "estado", formato = "votos")
  expect_equal(nrow(d), 32); expect_equal(sum(d$total), 59900728)   # sin el voto en el extranjero
  p <- obtener_votos("presidencia", 2018, nivel = "estado", formato = "votos"); expect_equal(sum(p$total), 56512557)
})
test_that("filtra por nombre y por clave", {
  a <- obtener_votos("presidencia", 2024, estado = "edomex", municipio = "Toluca"); b <- obtener_votos("presidencia", 2024, municipio = "15106")
  expect_equal(a, b); expect_equal(a$cvegeo, "15106"); expect_true(all(substr(obtener_votos(estado = c("Puebla", "09"))$cvegeo, 1, 2) %in% c("21", "09")))
})
test_that("avisa de las coaliciones y de lo que no hay", {
  expect_message(obtener_votos("presidencia", 2006), "coalici"); expect_error(obtener_votos("presidencia", 2020), "2018")
  expect_error(comparar_votos("presidencia", 2006, 2012, "prd"), "votos propios"); expect_error(obtener_votos("alcaldes"), "ayuntamientos")
  expect_error(obtener_votos("gubernatura", 2023, estado = "Puebla"), "no hubo")
})
test_that("competencia, cambio e historia", {
  x <- data.frame(pan = c(50, 100), pri = c(50, 0), margen = c(0, 100)); r <- calcular_competencia(x)
  expect_equal(r$partidos_efectivos, c(2, 1)); expect_equal(as.character(r$competencia), c("muy cerrada", "sin competencia"))
  k <- comparar_votos("presidencia", 2018, 2024, "participacion", nivel = "estado"); expect_equal(k$cambio, round(k$participacion_2024 - k$participacion_2018, 1))
  h <- historia_votos("presidencia", municipio = "09014"); expect_equal(h$anio, c(1994, 2000, 2006, 2012, 2018, 2024))
})
test_that("el mapa se dibuja", {
  skip_if_not_installed("contextoMX"); skip_if_not_installed("sf"); skip_if_not_installed("ggplot2")
  f <- tempfile(fileext = ".png"); expect_no_error(ggplot2::ggsave(f, mapa_votos(obtener_votos(estado = "Morelos")), width = 4, height = 4, dpi = 50))
})
