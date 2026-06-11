-- Active: 1781127404985@@127.0.0.1@3307@techfactory_db
create table setores (
    id_setor int primary key auto_increment,
    nome_setores varchar(250) not null,
    localizacao varchar(250) not null
);

create table colaboradores (
    id_colaborador int primary key auto_increment,
    nome_colaborador varchar (250),
    cpf varchar (14) unique,
    email varchar(100) not null unique,
    cargo varchar(250) not null,
    data_admissao date not null,
    id_setor int,
    Foreign Key (id_setor) REFERENCES (id_setor)
);

create table equipamento (
    id_equipamento int primary key auto_increment,
    nome_equipamento varchar (250) not null,
    descricao text not null,
    fabricante varchar(250)
)

