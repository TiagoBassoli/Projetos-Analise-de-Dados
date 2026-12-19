select -- abaixo seleção de todas as colunas importantes para análise:
	st.Name as "Nome da Loja", -- Nome da Loja
	count(o.orderid) as "Pedidos", -- Pedidos (Contei quantos eram)
	sum(o.ordertotal) as "Faturamento", -- Faturamento (Somei valor de cada venda)
	count(distinct(c.customerid)) as "Clientes", -- Clientes (Contei o número de clientes distintos cadastrados)
	st.city as Cidade, -- Cidade
	avg(DATEDIFF(day, o.OrderDate, o.ShippedDate)) as 'Prazo (dias)', -- Prazo de entrega em dias (Média da diferença do pedido e entrega)
	st.stateorregion as Estado -- Estado
from sales.Store as st
left join [sales].[Order] o on o.StoreID = st.StoreID -- Aqui conectei essa tabela das lojas com outras complementares
left join sales.Customer c on c.CustomerID = o.CustomerID -- Que no caso foram as de clientes e de demandas
group by st.name, st.City, st.StateOrRegion -- agrupei todos os cálculos por nome da loja, cidade e Estado
order by faturamento desc -- Ordenei para mostrar primeiro as lojas com maior faturamento

