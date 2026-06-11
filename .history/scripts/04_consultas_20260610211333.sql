-- Active: 1781127404985@@127.0.0.1@3307@techfactory_db
-- 1
select *
from setores;

--2 
select nome_colaborador, cargo, email
from colaboradores;

--3
select patrimonio, descricao, fabricante
from equipamento;

--4
select descricao, status_equipamento
from equipamento;

--5 
select *
from colaboradores
where data_admissao > '2026-08-26';

--6
select *
from equipamento
where data_aquisicao > '2026-10-19';

--7 
select *
from fornecedores
where cidade = "Tocantins";



-- 8
select id_equipamento
from equipamento
inner join categorias
on equipamento.id_categorias = categorias.id_categorias
where categorias.nome_categorias = 'Qualidade'

--9
select *
from colaboradores
where cargo = 'Chefe'


--10 
select *
from fornecedores
where telefone is not null;


--11

select *
from equipamento
where descricao like '%Notbook%';


--12
select *
from suporte_tecnico
where prioridade = 'Alto';

--13
select *
from suporte_tecnico
where status_chamado ='Em andamento';


--14
select *
from equipamento
order by data_compra asc;

--15
select *
from equipamento
order by data_compra desc;

--16

select count(*) as Todos_equipamentos
from colaboradores;

--17 
select count(*) as Total_equipamentos
from equipamento;

--18
select min(data_admissao) as Data_passada
from colaboradores;

--19 
select categorias.nome_categorias, count(equipamento.id_equipamento) as Quantidade
from categorias
join equipamento
on categorias.id_categorias = equipamento.id_categorias
group by categorias.nome_categorias;
--20

select fornecedores.razao_social, count(equipamento.id_equipamento) as Quantidade
from fornecedores
join equipamento
on fornecedores.id_fornecedor = equipamento.id_fornecedor
group by fornecedores.razao_social;

--21
select colaboradores.nome_colaborador, setores.nome_setores
from colaboradores
join departamentos
on coloboradores.id_categoria = setores.id_categoria;

--22
select equipamento.descricao, categorias.nome_categorias
from equipamento
join categorias
on equipamento.id_categorias = categoria.id_categoria; 


--23
select equipamento.descricao, fornecedores.razao_social, equipamento.status_equipamento
from equipamento
join fornecedores
on equipamento.id_fornecedor = fornecedores.id_fornecedor;

--24

select *
from equipamento
where data_aquisicao =
(
    select max(data_compra)
    from equipamento
);

--25

select *
from colaboradores
where data_admissao >
(
    select avg(data_admissao)
    from colaboradores
);