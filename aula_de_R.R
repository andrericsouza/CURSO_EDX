# Curso de R
## Instalação de pacotes
install.packages("dslabs")
## Carregar o pacote
library(dslabs)
## carregar o banco de dados
data("murders")
## definir variavel
a <- 1
## ver o valor do variavel
a
## ver todas as variaveis ja carregadas
ls()
## criar um vetor (c é o comando para concatenar)
x <- c(31, 4, 15, 92, 65)
## ver os nomes das colunas e um exemplo/resumo do dataframe
str(murders)
## ver as primeiras 6 linhas do dataframe
head(murders)
## ver os dados de uma coluna especifica (population)
murders$population
## coletar nomes das colunas do dataframe
names(murders)
## ordenar os dados de uma coluna em ordem crescente
sort(murders$total)
## exibir os indices da ordenação dos dados, mas sem mudar os dados de lugar
order(x)
## salvar os indices de ordenação e usar eles para ordenar
index <- order(x)
x[index]
## filtrar com base em uma lista, use [x:y], aonde x é o indice inicial e y é o final(inclusivo)
x[1:3]
## filtrar tabela com base no indice/sequencia da linha
murders$state[1:10]
murders$abb[1:10]
## vamos coletar os indices da ordem total de homicidios
index <- order(murders$total)
## vendo a coluna de abreviatura dos estados ordenados com base no indice de total de homicidios.
murders$abb[index]
## para obter o maior valor
max(murders$total)
## comando que retorna o indice do valor maximo.
i_max <- which.max(murders$total)
## usando o indice para ver o estado com maior valor de homicidios
murders$state[i_max]
## tendo uma lista/vetor de dados e eu quiser saber qual a posicao cada numero ocupa no rank
rank(x)
## ver qual o estado com mais população
murders$state[which.max(murders$population)]
## multiplicando todos os valores de uma lista por 2.54
x * 2.54
## subtrair de todos os valores o numero 2
x - 2
## se tiver dois vetores do mesmo tamanho, podemos fazer operações com eles.
### calculando a taxa de homicidios por cada 100.000
### total da população multiplicado por 100000 dividido pela população.
murder_rate <- murders$total/murders$population*100000
### agora que temos a taxa de homicidios de cada estado, vamos ordenar pra ver qual o maior
murders$state[order(murder_rate, decreasing = TRUE)]
### se desejamos obter um vetor com a taxa de homicidios <= 0.71 podemos fazer operações que geram True/False
index <- murder_rate <= 0.71
### pra ver o resultado
index
### agora que temos o index com True/False podemos ver quais se encaixam na regra <= 0.71
murders$state[index]
## função sum soma quantos valores sao verdadeiros
sum(index)
## operador logico E >>> &
### filtrar estados west e com muder_rate <= 1
west <- murders$region == "West"
safe <- murder_rate <= 1
### aplicando a logica
index <- safe & west
### visualizando o resutlado
murders$state[index]
## listar os indices que sao verdadeiros
x <- c(FALSE, TRUE, FALSE, TRUE, TRUE, FALSE)
which(x)
## para descobrir o index de alguma coisa que desejamos
index <- match(c("New York", "Florida"), murders$state)
index
## para ver se algum valor de uma lista existe em outra usamos o %in%
x <- c("a", "b", "c", "d", "e")
y <- c("a", "d", "f")
y %in% x
## para gerar um grafico é muito simples
x <- murders$population /10^6
y <- murders$total
plot(x, y)
## para ver um histogama
hist(murders$population)
## para um grafico de boxplot
boxplot(population~region, data = murders)
