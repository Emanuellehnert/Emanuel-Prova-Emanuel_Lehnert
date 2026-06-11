-- Active: 1781127404985@@127.0.0.1@3307@techfactory_db
drop table colaboradores;
drop table suporte_tecnico;
drop table categorias;
drop table equipamento;
drop table fornecedores;
drop table manutencoes;



create table setores (
    id_setor int primary key auto_increment,
    nome_setores varchar(200) not null,
    localizacao varchar(200) not null
);

create table colaboradores (
    id_colaborador int primary key auto_increment,
    nome_colaborador varchar (200),
    cpf varchar (14) unique,
    email varchar(200) not null unique,
    cargo varchar(200) not null,
    data_admissao date not null
    id_setor int,
    Foreign Key (id_setor) REFERENCES setores(id_setor)
);

--id_setor int,
    --Foreign Key (id_setor) REFERENCES setores(id_setor)




--id_equipamento int,
    --Foreign Key (id_equipamento) REFERENCES equipamento(id_equipamento)
create table equipamento (
    id_equipamento int primary key auto_increment,
    patrimonio int not null unique,
    nome_equipamento varchar (200) not null,
    descricao text not null,
    fabricante varchar(200),
    modelo varchar(200),
    data_compra date not null,
    status_equipamento varchar (200) not null
    id_categorias int,
    Foreign Key (id_categorias) REFERENCES categorias(id_categorias),
    id_fornecedor int, 
    Foreign Key (id_Fornecedor) REFERENCES fornecedores(id_Fornecedor),
    id_colaborador int,
    Foreign Key (id_categorias) REFERENCES categorias(id_categorias)
);



--id_categorias int,
    --Foreign Key (id_categorias) REFERENCES categorias(id_categorias),
    --id_fornecedor int, 
    --Foreign Key (id_Fornecedor) REFERENCES fornecedores(id_Fornecedor),
    --id_colaborador int,
  --  Foreign Key (id_categorias) REFERENCES categorias(id_categorias)






create table categorias (
    id_categorias int primary key auto_increment,
    nome_categorias varchar (200) not null
);
    
create table fornecedores (
    id_fornecedor int primary key auto_increment,
    razao_social varchar (200) not null,
    -- CNJPJ varchar (30) not null unique,
    telefone varchar (25) not null unique,
    cidade varchar (200) not null
);

create table suporte_tecnico (
    id_suporte int primary key auto_increment,
    numero_chamado int not null,
    data_abertura date not null,
    descricao text,
    prioridade varchar (200),
    status_chamado varchar (200),
    data_encerramento date not null,
    id_colaborador int,
    Foreign Key (id_colaborador) REFERENCES colaboradores(id_colaborador),
    id_equipamento int,
    Foreign Key (id_equipamento) REFERENCES equipamento(id_equipamento)

); 
--id_colaborador int,
    --Foreign Key (id_colaborador) REFERENCES colaboradores(id_colaborador),
    --id_equipamento int,
    --Foreign Key (id_equipamento) REFERENCES equipamento(id_equipamento)








create table manutencoes(
    id_manutencoes int primary key auto_increment,
    data_manutencao date not null,
    descricao text,
    tempo_manutencao int not null,
    custo_manutencao decimal (10,2) not null
    --id_suporte int,
    --Foreign Key (id_suporte) REFERENCES suporte_tecnico(id_suporte
);    


--id_suporte int,
    --Foreign Key (id_suporte) REFERENCES suporte_tecnico(id_suporte)