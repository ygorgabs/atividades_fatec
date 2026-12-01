-- parte 1 ex 2

use COMPROBEM;

insert into Material(CdMat, DescMatPrima) values 
	(100,'Enxofre'),
	(101,'Areia Monaztica'),
	(102,'Argila Moída');

insert into Almoxarife(NAlmox, Almoxarife) values 
	(1001,'Joao da Silva'),
	(1002,'Antônio Prado'),
	(1003,'Lourenço Dias'),
	(1004,'João Antônio'),
	(1005,'Silvino Torres'),
	(1006,'Antônio Sanos'),
	(1007,'Valter Souza'),
	(1008,'Sergio Melo');

insert into CentroCusto(CCusto,NomeCC) values 
	('10A','Sub-1'),
	('10B','Mult-2'),
	('11A','Sub-2'),
	('12A','Sub-3');

insert into Secao(Secao,NomeSecao,CCusto) values 
	(010,'ADM','12A'),
	(020,'Manutenção','10A'),
	(021,'Produção-1','10A'),
	(022,'Reparos','10B'),
	(023,'Produção-2','11A'),
	(024,'Produção-3','11A'),
	(025,'Escritório','10B');

insert into Requisicao(NumReq,DtReq,Secao,NAlmox) values 
	(101,'2002-06-01',020,1001),
	(102,'2002-06-01',021,1002),
	(103,'2002-06-01',022,1003),
	(104,'2002-06-02',023,1004),
	(105,'2002-06-02',024,1005),
	(106,'2002-06-02',020,1002),
	(107,'2002-06-03',025,1008),
	(108,'2002-06-03',025,1001),
	(109,'2002-06-04',021,1006),
	(110,'2002-06-04',010,1007),
	(111,'2002-06-04',010,1008);

insert into Item_Requisicao(NumReq,CdMat,QtdReq,VlrUnit) values 
	(101,100,8,12.5),
	(101,101,5,10),
	(102,102,25,3.4),
	(103,100,5,12.8),
	(103,101,7,12),
	(104,100,12,12),
	(104,101,9,11.3),
	(105,102,20,3.46),
	(106,100,15,15),
	(106,101,4,11),
	(107,101,7,13),
	(108,100,12,11.8),
	(109,101,5,12),
	(110,102,25,3.2),
	(111,100,15,1.3);
	
	
	
	