-- parte 1 comandos DDL e DML
use COMPROBEM;
-- ex 3 

insert into CentroCusto(CCusto,NomeCC) values ('13A','Sub-4');
insert into Secao(Secao,NomeSecao,CCusto) values (26,'Produção-4','13A');
insert into Almoxarife(NAlmox, Almoxarife) values (1009,'Mateus da Silva');
insert into Material(CdMat, DescMatPrima) values (103,'Cobre');

-- ex 4

update Secao set NomeSecao = 'Seção Teste 001', CCusto ='11A' where Secao = 26;

-- ex 5

delete from CentroCusto where CCusto = '10C';

-- ex 6

alter table Material add VlrUnitAtual decimal(10,2);

-- ex 7

alter table Material drop column VlrUnitAtual;

-- ex 8

select * from Almoxarife where Almoxarife like 'João%';

-- ex 9

select distinct Secao,DtReq from Requisicao;

-- ex 10

select Secao, NomeSecao, CCusto from Secao where CCusto like '10B' or CCusto like '12A';

-- ex 11

select * from Requisicao where Secao = 20 and DtReq < '2002-06-02';

-- ex 12 

select * from Requisicao where DtReq between '2002-06-03' and '2002-06-13';

-- ex 13 

select * from Requisicao where DtReq >= '2002-06-03' limit 3;

-- ex 14

select * from Secao  where Secao % 2 = 0;

