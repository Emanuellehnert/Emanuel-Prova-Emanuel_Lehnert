-- Active: 1781127404985@@127.0.0.1@3307@techfactory_db
insert into setores (id_setor, nome_setores, localizacao) VALUES
(1, 'Produção','Predio A'),
(2, 'Engenharia','Predio B'),
(3, 'Qualidade','Predio C'),
(4, 'Logística','Predio D')
(5, 'Tecnologia da Informação','Predio E');

insert into colaboradores (id_colaborador, nome_colaborador, cpf, email, cargo, data_admissao) VALUES
(1, "Robson","105.289.034-92", "Robson123@gmail.com", "Chefe", "2026-12-30"),
(2, "Cleiton","134.234.025-91", "Cleiton123@gmail.com", "Gerente", "2026-11-29"),
(3, "Felps","123.234.023-65", "Felps123@gmail.com", "Sub-Gerente", "2026-10-28"),
(4, "Julio","134.212.056-45", "Julio123@gmail.com", "Supervisor", "2026-09-27"),
(5, "Rafael Matosso","143.267.78-67", "Rafinha123@gmail.com", "Estagiario", "2026-08-26");

insert into equipamento (id_equipamento, patrimonio, nome_equipamento, descricao, fabricante, modelo, data_compra, status_equipamento) VALUES
("1","1234","Computador","PC show","WEG","A21","2026-12-12","Ótimo"),
("2","1232","Notbook","Notbook show","WEG","A22","2026-12-23","Bom"),
("3","1231","Servidor","Servidor bom","WEG","A23","2026-08-17","Ok"),
("4","1237","Impressora","Impressora boa","WEG","A24","2026-09-11","Ótimo"),
("5","1236","Switches","Switche bom","WEG","A25","2026-10-19","Pessimo"),
("6","1235","Tablets Industriais","Tablet show","WEG","A26","2026-11-20","Bom");

insert into categorias (id_categorias, nome_categorias) VALUES
(1,"Computação"),
(2,"Rede"),
(3,"Impressão"),
(4,"Mobilidade"),
(5,"Servidores");

insert into fornecedores (id_fornecedor, razao_social, CNPJ, telefone, cidade) VALUES
(1,"MatossoTec",123456789102451234,47991928967,"Amapa"),
(2,"EngelTec",123456789102455643,47991926789,"Roraima"),
(3,"LehnertTec",123456789102451678,47991923678,"Brasilia"),
(4,"DechampsTec",123456789102458365,47991923243,"Tocantins");

insert into suporte_tecnico (id_suporte, numero_chamado, data_abertura, descricao, prioridade, status_chamado, data_encerramento,id_colaborador,id_equipamento) VALUES
(1,1,"2026-10-23","Bom","Alto","Em andamento","2026-11-23",1,1),
(2,2,"2026-09-23","Bom","Baixo","Concluido","2026-10-23",2,2),
(3,3,"2026-08-23","Bom","Medio","Cancelado","2026-09-23",3,3),
(4,4,"2026-07-23","Bom","Alto","Em andamento","2026-08-23",4,4);

insert into manutencoes (id_manutencoes,data_manutencao,descricao,tempo_manutencao,custo_manutencao) VALUES
(1, '2026-12-25','Concluido',10,"1300.00"),
(1, '2026-12-25','Concluido',10,"1310.00"),
(1, '2026-12-25','Concluido',10,"1320.00"),
(1, '2026-12-25','Concluido',10,"1330.00"),
(1, '2026-12-25','Concluido',10,"1350.00"),