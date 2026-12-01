-- parte 1 ex 1
create database COMPROBEM;

use COMPROBEM;

create table Material(
CdMat numeric(3,0) not null primary key,
DescMatPrima varchar(15)
);

create table Almoxarife(
NAlmox numeric (4,0) not null primary key,
Almoxarife varchar(30)
);

create table CentroCusto(
CCusto char(3) not null primary key,
NomeCC varchar(10)
);

create table Secao(
Secao numeric(3,0) not null primary key,
NomeSecao varchar(20),
CCusto char(3) not null,
constraint FK_Sec_CC foreign key(CCusto) references CentroCusto(CCusto)
);

create table Requisicao(
NumReq numeric(7,0) not null primary key,
DtReq date,
Secao numeric(3,0) not null,
NAlmox numeric(4,0) not null,
constraint FK_Req_Sec foreign key(Secao) references Secao(Secao),
constraint FK_Req_Almox foreign key(NAlmox) references Almoxarife(NAlmox)
);

create table Item_Requisicao(
NumReq numeric(7,0) not null,
CdMat numeric(4,0) not null,
QtdReq int,
VlrUnit decimal(10,2),
constraint FK_Item_Req foreign key(NumReq) references Requisicao(NumReq),
constraint FK_Item_Mat foreign key(CdMat) references Material(CdMat),
constraint PK_Item primary key(NumReq, CdMat)
);
