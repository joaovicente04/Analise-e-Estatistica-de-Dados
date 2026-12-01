
# =====================================================
# PROJETO DE ANALISE ESTATISTICA
# ARQUIVO 05 - ANALISE COMPLEMENTAR
# =====================================================


# 1. CALCULAR A MEDIA GERAL DE CADA ESTUDANTE

dados$media_geral <- rowMeans(
  dados[, c(
    "math.score",
    "reading.score",
    "writing.score"
  )]
)


# 2. RESUMO ESTATISTICO DA MEDIA GERAL

summary(dados$media_geral)


# 3. CALCULAR A MEDIA GERAL DA TURMA

mean(dados$media_geral)


# 4. CALCULAR O DESVIO-PADRAO DA MEDIA GERAL

sd(dados$media_geral)


# 5. HISTOGRAMA DA MEDIA GERAL

hist(
  dados$media_geral,
  main = "Distribuicao da media geral dos estudantes",
  xlab = "Media geral",
  ylab = "Frequencia",
  breaks = 10
)


# 6. COMPARAR A MEDIA GERAL POR CURSO PREPARATORIO

aggregate(
  media_geral ~ test.preparation.course,
  data = dados,
  FUN = mean
)
