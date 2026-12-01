
# =====================================================
# PROJETO DE ANALISE ESTATISTICA
# ARQUIVO 04 - TESTES DE HIPOTESE
# =====================================================


# 1. TESTE T DE WELCH
# Comparacao das notas de matematica
# entre os grupos do curso preparatorio


# Verificar quantidade de estudantes por grupo

table(dados$test.preparation.course)


# Calcular a media de matematica por grupo

aggregate(
  math.score ~ test.preparation.course,
  data = dados,
  FUN = mean
)


# Realizar o teste t de Welch

teste_curso <- t.test(
  math.score ~ test.preparation.course,
  data = dados,
  alternative = "two.sided",
  conf.level = 0.95
)


# Exibir resultado do teste

print(teste_curso)


# =====================================================
# 2. TESTE DE CORRELACAO DE PEARSON
# Relacao entre matematica e leitura
# =====================================================


correlacao <- cor.test(
  dados$math.score,
  dados$reading.score,
  method = "pearson"
)


# Exibir resultado

print(correlacao)
