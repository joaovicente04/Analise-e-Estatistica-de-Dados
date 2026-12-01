
# =====================================================
# PROJETO DE ANALISE ESTATISTICA
# ARQUIVO 03 - GRAFICOS
# =====================================================


# 1. HISTOGRAMA DE MATEMATICA

hist(
  dados$math.score,
  main = "Distribuicao das notas de matematica",
  xlab = "Nota",
  ylab = "Frequencia",
  breaks = 10
)


# 2. HISTOGRAMA DE LEITURA

hist(
  dados$reading.score,
  main = "Distribuicao das notas de leitura",
  xlab = "Nota",
  ylab = "Frequencia",
  breaks = 10
)


# 3. HISTOGRAMA DE ESCRITA

hist(
  dados$writing.score,
  main = "Distribuicao das notas de escrita",
  xlab = "Nota",
  ylab = "Frequencia",
  breaks = 10
)


# 4. BOXPLOT COMPARATIVO

boxplot(
  dados$math.score,
  dados$reading.score,
  dados$writing.score,
  names = c("Matematica", "Leitura", "Escrita"),
  main = "Comparacao das notas dos estudantes",
  ylab = "Nota",
  col = "lightblue"
)


# 5. GRAFICO DE DISPERSAO

plot(
  dados$math.score,
  dados$reading.score,
  main = "Relacao entre matematica e leitura",
  xlab = "Nota de matematica",
  ylab = "Nota de leitura",
  pch = 19
)


# 6. LINHA DE TENDENCIA

abline(
  lm(reading.score ~ math.score, data = dados),
  lwd = 2
)
