# Análise Estatística do Desempenho de Estudantes

Projeto de análise de dados utilizando **R** e **RStudio**.

---

## 1. Introdução

A análise de dados é uma ferramenta importante para compreender situações, identificar padrões e apoiar a tomada de decisões. Em diferentes áreas, os dados permitem transformar informações isoladas em resultados que podem ser interpretados de maneira mais clara.

Neste projeto, foi realizada uma análise estatística de uma base de dados sobre o desempenho de estudantes em avaliações de matemática, leitura e escrita. O trabalho foi desenvolvido utilizando a linguagem **R** e o ambiente **RStudio**, com o objetivo de aplicar conceitos de estatística descritiva, visualização de dados e testes de hipóteses.

Além de calcular medidas estatísticas, a análise buscou observar possíveis relações entre as notas dos estudantes e verificar se a participação em um curso preparatório está associada a diferenças no desempenho.

O projeto também permitiu praticar etapas fundamentais de um processo de análise de dados, desde a importação e verificação da base até a interpretação dos resultados.

---

## 2. Objetivos

### 2.1 Objetivo geral

Analisar o desempenho dos estudantes por meio de técnicas estatísticas e recursos de visualização de dados, utilizando R e RStudio.

### 2.2 Objetivos específicos

- Importar e verificar a estrutura da base de dados;
- Identificar a presença de valores ausentes;
- Calcular medidas de tendência central e dispersão;
- Comparar o desempenho nas avaliações de matemática, leitura e escrita;
- Construir gráficos para facilitar a interpretação dos dados;
- Investigar a relação entre as notas de matemática e leitura;
- Verificar se existe diferença no desempenho em matemática entre estudantes que realizaram ou não o curso preparatório;
- Calcular a média geral dos estudantes e comparar os resultados de acordo com a participação no curso preparatório.

---

## 3. Base de dados

Para a realização do projeto, foi utilizada uma base de dados contendo informações sobre o desempenho de estudantes em avaliações escolares.

A base original possui **1.000 registros** e **8 variáveis**, incluindo informações sobre características dos estudantes e suas notas nas avaliações.

Durante o desenvolvimento da análise, foi criada uma variável adicional chamada `media_geral`, calculada a partir das notas de matemática, leitura e escrita. Com isso, o objeto utilizado no R passou a apresentar **9 variáveis**.

Entre as variáveis utilizadas na análise, destacam-se:

| Variável | Descrição |
| :--- | :--- |
| `math.score` | Nota obtida em matemática |
| `reading.score` | Nota obtida em leitura |
| `writing.score` | Nota obtida em escrita |
| `test.preparation.course` | Indica se o estudante realizou o curso preparatório |
| `media_geral` | Média das notas de matemática, leitura e escrita |

As notas foram utilizadas para calcular estatísticas, construir gráficos e realizar testes de hipóteses.

A variável referente ao curso preparatório foi utilizada para separar os estudantes em dois grupos: aqueles que concluíram o curso e aqueles que não realizaram a preparação.

> **Figura 1** – *Verificação inicial da base de dados*

---

## 4. Metodologia

O desenvolvimento do projeto foi dividido em etapas, com cada script responsável por uma parte da análise.

Inicialmente, os dados foram importados para o RStudio e sua estrutura foi verificada. Em seguida, foram calculadas estatísticas descritivas para compreender o comportamento das notas.

Na etapa seguinte, foram construídos gráficos para visualizar a distribuição das notas e observar possíveis relações entre as variáveis.

Por fim, foram aplicados testes estatísticos para investigar questões relacionadas ao desempenho dos estudantes.

A análise foi organizada nos seguintes scripts:

- `01_importacao_dados.R`
- `02_estatisticas_descritivas.R`
- `03_graficos.R`
- `04_testes_hipotese.R`
- `05_analise_complementar.R`

Essa organização facilitou a execução e a manutenção do projeto, permitindo separar a preparação dos dados, os cálculos e as análises realizadas.

---

## 5. Importação e tratamento dos dados

A primeira etapa consistiu na importação da base para o RStudio.

Após a leitura do arquivo, foram utilizadas funções para verificar a quantidade de linhas e colunas, além da presença de valores ausentes.

A base utilizada na análise apresentou **1.000 linhas** e **9 colunas**. A quantidade de colunas corresponde à estrutura original dos dados, acrescida da variável `media_geral`, criada durante o projeto.

Na verificação realizada, não foram identificados valores ausentes nas variáveis analisadas.

Essa etapa foi importante para confirmar que os dados estavam disponíveis para a realização dos cálculos seguintes.

---

## 6. Análise estatística descritiva

A análise descritiva foi realizada para compreender melhor a distribuição das notas e identificar características gerais do desempenho dos estudantes.

Foram calculadas as seguintes medidas:

- Média;
- Mediana;
- Desvio padrão;
- Variância;
- Valor mínimo;
- Valor máximo.

A média representa o valor médio das notas, enquanto a mediana indica o valor central quando os resultados estão organizados em ordem crescente.

O desvio padrão e a variância foram utilizados para observar a dispersão das notas em relação à média. Já os valores mínimo e máximo permitiram identificar a amplitude dos resultados.

### 6.1 Resultados das avaliações

Os resultados obtidos foram organizados na tabela abaixo:

| Avaliação | Média | Mediana | Desvio padrão | Variância | Mínimo | Máximo |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Matemática | 66,09 | 66 | 15,16 | 229,92 | 0 | 100 |
| Leitura | 69,17 | 70 | 14,60 | 213,17 | 17 | 100 |
| Escrita | 68,05 | 69 | 15,20 | 230,91 | 10 | 100 |

A avaliação de leitura apresentou a maior média entre as três disciplinas, com **69,17 pontos**. Matemática apresentou a menor média, com **66,09 pontos**.

As médias de leitura e escrita ficaram relativamente próximas, enquanto matemática apresentou um resultado inferior às demais avaliações.

Em relação à dispersão, as três disciplinas apresentaram desvios padrão próximos. Isso indica que a variação das notas em torno das respectivas médias foi semelhante, embora os valores não sejam exatamente iguais.

Também foi possível observar que as notas máximas chegaram a **100** nas três avaliações. O menor resultado registrado foi **0** em matemática.

> **Figura 2** – *Tabela de estatísticas descritivas*

---

## 7. Visualização dos dados

A construção de gráficos foi utilizada para complementar os resultados numéricos e facilitar a compreensão do comportamento das notas.

### 7.1 Distribuição das notas de matemática

Foi construído um histograma para observar a distribuição das notas de matemática.

O histograma permite visualizar a frequência de estudantes em diferentes intervalos de notas, ajudando a identificar em quais faixas houve maior concentração de resultados.

A análise gráfica complementa a média e o desvio padrão, pois permite observar características da distribuição que não são representadas por uma única medida.

> **Figura 3** – *Distribuição das notas de matemática*

### 7.2 Comparação entre as disciplinas

Foi utilizado um gráfico de caixas (boxplot) para comparar as notas de matemática, leitura e escrita.

Esse tipo de gráfico permite observar a mediana, a distribuição central dos dados, a dispersão e a presença de possíveis valores extremos.

A comparação visual possibilita identificar diferenças entre as avaliações e verificar se os resultados apresentam comportamentos semelhantes.

> **Figura 4** – *Comparação das notas dos estudantes*

### 7.3 Relação entre matemática e leitura

Também foi construído um gráfico de dispersão entre as notas de matemática e leitura.

Cada ponto representa um estudante, permitindo observar como as duas notas se comportam em conjunto.

Foi adicionada uma linha de regressão linear para facilitar a visualização da tendência geral entre as variáveis.

A análise desse gráfico foi complementada pelo cálculo da correlação de Pearson, apresentado na seção de testes estatísticos.

> **Figura 5** – *Relação entre matemática e leitura*

---

## 8. Testes de hipóteses

Os testes de hipóteses foram utilizados para investigar relações entre as variáveis e avaliar se as diferenças observadas nos dados poderiam ser consideradas estatisticamente significativas.

Foram realizados dois procedimentos: o **teste t de Welch** e o **teste de correlação de Pearson**.

### 8.1 Comparação das notas de matemática por curso preparatório

O primeiro teste teve como objetivo verificar se existe diferença entre as médias das notas de matemática dos estudantes que concluíram o curso preparatório e daqueles que não realizaram o curso.

Para essa análise, foi utilizado o **teste t de Welch**, indicado para comparar as médias de dois grupos independentes sem exigir que suas variâncias sejam iguais.

As hipóteses consideradas foram:

- **Hipótese nula ($H_0$):** não existe diferença entre as médias das notas de matemática dos dois grupos.
- **Hipótese alternativa ($H_1$):** existe diferença entre as médias das notas de matemática dos dois grupos.

Foi adotado um nível de significância de **5%**, correspondente a um intervalo de confiança de **95%**.

A interpretação do resultado foi realizada com base no valor-p apresentado pelo RStudio. Quando o valor-p é menor que `0,05`, rejeita-se a hipótese nula. Caso contrário, não há evidência estatística suficiente para rejeitá-la.

**Resultado do teste**

> **Figura 6** – *Resultado do teste t de Welch*

### 8.2 Correlação entre matemática e leitura

O segundo teste teve como objetivo investigar a existência de uma relação linear entre as notas de matemática e leitura.

Foi utilizado o **coeficiente de correlação de Pearson**, que varia entre `-1` e `1`.

Valores próximos de `1` indicam uma relação linear positiva forte, enquanto valores próximos de `-1` indicam uma relação linear negativa forte. Valores próximos de `0` indicam uma relação linear fraca ou inexistente.

As hipóteses consideradas foram:

- **Hipótese nula ($H_0$):** não existe correlação linear entre as notas de matemática e leitura na população.
- **Hipótese alternativa ($H_1$):** existe correlação linear entre as notas de matemática e leitura na população.

O teste foi realizado considerando um nível de significância de **5%**.

**Resultado do teste**

> **Figura 7** – *Resultado do teste de correlação de Pearson*

---

## 9. Análise complementar: média geral dos estudantes

Além das análises individuais por disciplina, foi calculada uma média geral para cada estudante.

Essa variável foi criada a partir das notas de matemática, leitura e escrita, permitindo reunir o desempenho nas três avaliações em uma única medida.

A média geral foi utilizada para observar a distribuição do desempenho global dos estudantes e comparar os resultados de acordo com a participação no curso preparatório.

### 9.1 Distribuição da média geral

Foi construído um histograma para visualizar a distribuição das médias gerais.

O gráfico permite observar como os resultados estão distribuídos e identificar as faixas de média com maior frequência.

> **Figura 8** – *Distribuição da média geral dos estudantes*

### 9.2 Comparação por curso preparatório

A média geral também foi comparada entre os estudantes que concluíram o curso preparatório e aqueles que não realizaram o curso.

Os resultados obtidos foram:

| Participação no curso | Média geral |
| :--- | :---: |
| Concluído | 72,07 |
| Não realizado | 65,04 |

A diferença entre as médias foi de aproximadamente **7,03 pontos**.

Os estudantes que concluíram o curso preparatório apresentaram uma média geral superior à dos estudantes que não realizaram o curso.

Esse resultado mostra uma diferença descritiva entre os grupos. Entretanto, a comparação das médias, por si só, não permite afirmar que o curso preparatório foi a causa dessa diferença.

Outros fatores podem estar relacionados ao desempenho dos estudantes, e uma conclusão mais ampla exigiria análises adicionais.

> **Figura 9** – *Média geral por participação no curso preparatório*

---

## 10. Considerações finais

A realização deste projeto permitiu aplicar diferentes técnicas de análise estatística em uma base de dados sobre o desempenho de estudantes.

A etapa de verificação inicial confirmou que a base original possuía **1.000 registros** e **8 variáveis**. Durante a análise, foi criada a variável `media_geral`, fazendo com que o objeto utilizado no R passasse a apresentar **9 variáveis**. Na verificação realizada, não foram identificados valores ausentes.

Na análise descritiva, leitura apresentou a maior média, seguida de escrita e matemática. As três avaliações tiveram níveis de dispersão próximos, indicando uma variação semelhante das notas em torno de suas médias.

A construção dos gráficos contribuiu para uma melhor compreensão dos dados, permitindo visualizar a distribuição das notas, comparar as disciplinas e observar a relação entre matemática e leitura.

Na análise complementar, os estudantes que concluíram o curso preparatório apresentaram uma média geral aproximadamente **7,03 pontos** superior à dos estudantes que não realizaram o curso. Essa diferença representa uma associação observada na base, mas não deve ser interpretada isoladamente como uma relação de causa e efeito.

Os testes de hipóteses realizados complementaram a análise descritiva, permitindo investigar as diferenças entre grupos e a relação entre variáveis. Suas conclusões devem ser apresentadas de acordo com os valores-p e os coeficientes efetivamente obtidos durante a execução dos scripts.

De forma geral, o projeto contribuiu para o desenvolvimento de habilidades relacionadas à importação, organização, exploração e análise de dados utilizando R. Também reforçou a importância de combinar resultados numéricos, visualizações e testes estatísticos para construir uma interpretação mais consistente.

---

## 11. Organização do projeto

Para facilitar a execução e a compreensão do trabalho, os códigos foram separados em arquivos com funções específicas.

| Arquivo | Finalidade |
| :--- | :--- |
| `01_importacao_dados.R` | Importação e verificação da base |
| `02_estatisticas_descritivas.R` | Cálculo das medidas estatísticas |
| `03_graficos.R` | Construção das visualizações |
| `04_testes_hipotese.R` | Aplicação dos testes estatísticos |
| `05_analise_complementar.R` | Cálculo e análise da média geral |

Essa estrutura tornou o projeto mais organizado e permitiu executar cada etapa de forma independente.

---

## 12. Ferramentas utilizadas

- **R:** linguagem utilizada para realizar os cálculos e a análise estatística;
- **RStudio:** ambiente utilizado para escrever, executar e organizar os scripts;
- **Base de dados:** conjunto de dados sobre desempenho de estudantes em avaliações de matemática, leitura e escrita.

---

## 13. Aprendizados

Durante o desenvolvimento do projeto, foram trabalhados conceitos de estatística descritiva, visualização de dados, correlação e testes de hipóteses.

Também foi possível praticar a organização de scripts em R, a criação de variáveis derivadas e a interpretação de resultados estatísticos.

O projeto serviu como uma oportunidade para aplicar conhecimentos teóricos em uma análise prática, utilizando dados para investigar questões e apresentar resultados de forma estruturada.
