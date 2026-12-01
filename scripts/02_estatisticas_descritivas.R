estatisticas <- data.frame(
  Avaliacao = c("Matematica", "Leitura", "Escrita"),
  Media = c(
    mean(dados$math.score),
    mean(dados$reading.score),
    mean(dados$writing.score)
  ),
  Mediana = c(
    median(dados$math.score),
    median(dados$reading.score),
    median(dados$writing.score)
  ),
  Desvio_Padrao = c(
    sd(dados$math.score),
    sd(dados$reading.score),
    sd(dados$writing.score)
  ),
  Variancia = c(
    var(dados$math.score),
    var(dados$reading.score),
    var(dados$writing.score)
  ),
  Minimo = c(
    min(dados$math.score),
    min(dados$reading.score),
    min(dados$writing.score)
  ),
  Maximo = c(
    max(dados$math.score),
    max(dados$reading.score),
    max(dados$writing.score)
  )
)

estatisticas[, -1] <- round(estatisticas[, -1], 2)

View(estatisticas)