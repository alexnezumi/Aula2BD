select * from produtos;

select count(Nome_Produto) from produtos;
select count(Marca_Produto) from produtos;
select count(Preco_Unit) from produtos;

select * from clientes;

select count(Nome) from clientes;
select count(Email) from clientes;
select count(Telefone) from clientes;

select * from clientes where Telefone is null;

select count(*) from  clientes;

select * from pedidos;

select sum(Receita_Venda) from pedidos;

select 
	avg(Preco_Unit) as Media_Preco,
	min(Preco_Unit) as Menor_Preco,
	max(Preco_Unit) as Maior_Preco
from produtos; 

select 
	Marca_Produto, 
    count(*) 
from produtos
group by Marca_Produto
order by count(*) desc;

select  
	Escolaridade,
    count(*)
from clientes
where sexo = 'M'
group by escolaridade
order by count(*) desc;

select 
	Escolaridade,
    count(*)
from clientes
group by Escolaridade
having count(*) >25
order by count(*) desc;

select * from pedidos;

select * from clientes where ID_Cliente = 16;

select * from categorias;

select * from produtos;
select * from categoria;

select 
	produtos.ID_Produto,
    produtos.Nome_Produto,
    produtos.Marca_Produto,
    produtos.ID_Categoria,
    categorias.Categoria
from produtos inner join categorias
on produtos.ID_Categoria = categorias.ID_Categoria;

 
-- relacionar as tabelas com produtos

select * from produtos;
select * from pedidos;

select 
	pedidos.Data_Venda,
    pedidos.ID_Produto,
    produtos.Nome_Produto,
    pedidos.Qtd_Vendida
from pedidos inner join produtos
on pedidos.ID_Produto = produtos.ID_Produto;    

-- Desafio: Saber total de receita por marca de produto / aparecer receita (pedidos) e marca (produto)

select * from produtos;
select * from pedidos;

select 
	Marca_Produto, -- produtos
	Receita_Venda  -- pedidos
from produtos inner join pedidos;

-- quais produtos tem o valor acima da media 
select * from produtos;
select * from pedidos;




    
    
    
