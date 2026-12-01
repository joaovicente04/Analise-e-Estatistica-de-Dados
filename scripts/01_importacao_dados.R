
# Projeto de Analise Estatistica
# Importacao da base de dados

dados <- read.csv(
  "dados/StudentsPerformance.csv"
)

# Visualizar as primeiras linhas
head(dados)



# Quantidade de linhas e colunas
dim(dados)

# Nomes das variaveis
names(dados)

# Estrutura da base
str(dados)

# Resumo estatistico inicial
summary(dados)

colSums(is.na(dados))