# Performance das Lojas - BikeStores
Utilizando o banco de dados BikeStores, empresa imaginária de fabricação e venda de bicicletas, iniciamos uma análise para entender a evolução das lojas ao longo do tempo, principalmente entre 2009 e 2019. O objetivo inicial é fazer uma análise exploratória da performance dos produtos e lojas, perante os clientes, entendendo suas preferências, quanto e o que compram, se houve evolução nos pedidos durante o ano e onde está o maior impacto desta evolução.

<br>

## Análise exploratória de dados
<img align="right" width="500"  src="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Imagens/Consulta%20SQL.png?raw=true">
Iniciamos o projeto entendendo cada objeto, tabela, campo, tipos de dados e relacionamentos do modelo de dados BikeStores. Após identificar a tabela de clientes e vendas, desenvolvemos os scripts em SQL para explorar os dados e extrair os primeiros insights durante a análise exploratória de dados. Como por exemplo: <br><br>
- Quantidade de pedidos por loja <br>
- Faturamento <br>
- Número de clientes <br>
- Cidade da Loja <br>
- E informações média do prazo de entrega e estado. <br><br>
<a href="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Performance%20de%20Lojas%20da%20Bikestore.sql" target="_blank">Clique aqui</a> e acesse o script SQL no Github.

<br><br>

## Conclusão técnica SQL e principais achados
Com o SQL, podemos analisar, extrair, manipular e exibir os dados de uma base de dados de uma forma simples e rápida, apenas conectando direto na fonte dos dados. Porém, não é uma ferramenta dinâmica em com abordagem visual, pois cada vez que pricisa ver os dados de uma forma diferente, precisa reescrever o comando SQL para extrair os dados da forma que gostaria, porem os dados sempre serão exibidos em formato de tabela, deixando sua análise menos dinamica do que um dashboard, por exemplo.

A minha conclusão é que o SQL é sempre uma linguagem muito importante e deve ser utilizada para analisar um banco de dados antes de escolher outra ferramenta para análise dos dados, como o Power BI por exemplo. Ou seja, valide as informações no SQL e só depois considere outras ferramentas de acordo com a necessidade da empresa ou projeto que estiver atuando.
Não existe uma ferramenta melhor que a outra, existe ferramentas adequadas as necessidades apresentadas em cada projeto de dados.

### Achados da análise: <br> 
- Baldwin Bikes apresenta faturamento em média 500% maior que as demais lojas
- Nova York é o estado com maior número de clientes e pedidos
- As principais lojas estão nos EUA
- O maior prazo médio de entrega de todas as lojas é de 2 dias

<br>

## Transformação dos dados em Power Query
<img align="left" width="500"  src="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Imagens/Transforma%C3%A7%C3%A3o%20dos%20Dados%20em%20Power%20Query.png?raw=true">
Seguindo a idéia que SQL não é a melhor ferramenta para uma análise dinâmica e visual de informações, passei as tabelas do banco de dados da BikeStores para outra ferramenta, o Power BI.
Como o Power BI permite análises dinâmicas e visuais de forma simples, escrevendo menos código e permitindo o usuário total interação com a ferramenta, iniciei o processo de tratamento de dados por lá.
Importei tabelas complementares como categoria, estoque e marca para enriquecer a análise. <br><br>

<br><br><br><br>

## Criação de Tabela Calendário
<img align="right" width="400" src="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Imagens/Cria%C3%A7%C3%A3o%20de%20tabela%20calend%C3%A1rio%20com%20par%C3%A2metros%20(MinDate%20e%20MaxDate).png?raw=true">
Ainda no processo de transformação dos dados, criei uma tabela calendário, que serve para acompanharmos as datas de todo o período analisado, e filtrarmos de acordo com nossa preferência, seja ver a performance por ano, trimestre, mês, semanal e etc. Nessa análise em específico, foquei em trazer as informações anuais de cada loja.
A tabela calendário também serve para podermos fazer cálculos como de acumulado por período e outras demais análises. A data mínima dos pedidos das lojas era de 01/01/2009, e a data máxima de 31/12/2019. Registrei esses dois pontos (data mínima e data máxima) em dois parâmetros distintos, depois fiz a tabela completando as datas entre eles diariamente, ou seja todos os dias desde 01 de janeiro de 2009 e 31 de dezembro de 2019.
Também criei outras colunas contendo ano, mês e nome do mês que servem para complementar os dados. <br><br>

<br><br>

## Relacionando tabelas
<img align="left" width="500"  src="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Imagens/Relacionametos.png?raw=true">
Com todas as tabelas já importadas e tratadas, além da transformação dos dados, a etapa final antes da construção do dashboard (painel gráfico para apresentação dos dados)
foi de relacionar cada tabela entre si para que todos os futuros cálculos que fossem feitos, tivessem de onde tirar a informação consultada. Com isso pude criar medidas que calculam o prazo médio de entrega, a quantidade de pedidos e receita bruta.
Agora nos encaminhamos para a etapa final da análise, que é sintetizar tudo aquilo de mais relevante que foi achado em um dashboard que transmita a informação necessária com clareza e leveza.
<br><br><br><br><br><br><br><br>

## Dashboard Final no Power BI
<img align="right" width="550"  src="https://github.com/TiagoBassoli/Projetos-Analise-de-Dados/blob/main/Performance%20das%20Lojas%20-%20BikeStores/Imagens/Dashboard.png?raw=true">
Finalmente, o dashboard final está pronto! Com aparência profissional e com muitos insights relevantes, como a receita bruta, quantidade de pedidos e prazo médio em dias por loja.
Além de outros gráficos que mostram as categorias que mais geraram receita, as 5 marcas mais vendidas, a quantidade de pedidos anual de mês a mês e onde estão localizados os cliente.
O usuário ainda tem a liberdade no canto superior esquerdo de escolher qual loja quer analisar e qual ano também.
Por isso o Power BI é uma ferramenta de extrema importância, pois permite o usuário final fazer seus filtros e ter análises de forma dinâmica. 

<br><br>
<a href="https://app.powerbi.com/view?r=eyJrIjoiZTA0MzFmMTktYWFlMC00OGViLWJlZDgtYjQ0ZjAxZTkxMzU0IiwidCI6IjY1OWNlMmI4LTA3MTQtNDE5OC04YzM4LWRjOWI2MGFhYmI1NyJ9" target="_blank">Clique aqui</a> e acesse o a solução desenvolvida para a empresa BikeStores.
<br>
<a href="Performance das Lojas - BikeStores/Performance das Lojas da BIkeStore.pbix" target="_blank">Clique aqui</a> e acesse o arquivo .pbix no Github.
<br><br>

## Ferramentas e linguagens utilizadas
<div style="display: inline_block">
    <img align="center" alt="SQL" height="40" width="40" src="https://github.com/BruceFonseca/ferramentas/blob/main/logo.png?raw=true">
    <img align="center" alt="Power BI" height="40" width="40" src="https://github.com/BruceFonseca/ferramentas/blob/main/1200px-New_Power_BI_Logo.svg.png?raw=true">
</div>
