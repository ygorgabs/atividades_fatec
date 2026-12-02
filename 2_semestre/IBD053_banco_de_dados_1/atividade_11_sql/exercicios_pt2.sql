-- parte 2 
use COMPROBEM;

-- ex 1

select sec.NomeSecao as 'Nome da Seção', count(req.NumReq) as 'Qtd Requisções' 
from Requisicao as req 
inner join Secao as sec
on req.Secao = sec.Secao
where sec.NomeSecao = 'Produção-1';

-- ex 2

select req.Secao as 'Código', sec.NomeSecao as 'Seção', sum(item.VlrUnit * item.QtdReq) as 'Valor da Requisição'
from Requisicao as req
inner join Secao as sec on req.Secao = sec.Secao
inner join Item_Requisicao as item on req.NumReq = item.NumReq
group by req.Secao, sec.NomeSecao;

-- ex 3

select sec.NomeSecao as 'Seção', sum(item.VlrUnit * item.QtdReq) as 'Valor da Requisição'
from Requisicao as req
inner join Secao as sec on req.Secao = sec.Secao
inner join Item_Requisicao as item on req.NumReq = item.NumReq
where sec.NomeSecao like 'Manutenção'
group by sec.NomeSecao;

-- ex 4

select almox.Almoxarife as 'Nome', avg(item.VlrUnit * item.QtdReq) as 'Média das requisições'
from Requisicao as req
inner join Almoxarife as almox on req.NAlmox = almox.NAlmox 
inner join Item_Requisicao as item on req.NumReq = item.NumReq
where almox.Almoxarife not like '%Antônio%'and almox.Almoxarife not like '%João%'
group by almox.Almoxarife;

-- ex 5

select req.NumReq as 'Requisicao', almox.Almoxarife
from Requisicao as req
inner join Almoxarife almox on req.NAlmox = almox.NAlmox
where req.NumReq in (102,103,105,111);

-- ex 6

select DescMatPrima as 'Material'
from Material
where CdMat not in
	(select distinct item.CdMat
	from Requisicao as req
	inner join Secao as sec on req.Secao = sec.Secao  
	inner join Item_Requisicao item on item.NumReq = req.NumReq 
	where sec.CCusto like '12A');

-- ex 7

select m.CdMat, m.DescMatPrima as 'Material', max(item.VlrUnit) 'Valor unitário'
from Item_Requisicao item
inner join Material m on item.CdMat = m.CdMat
group by m.DescMatPrima, m.CdMat 
order by max(item.VlrUnit) desc
limit 1;

-- ex 8

select avg(result.qtd) as 'Requisições por Almoxarife' from 	
	(select count(req.NumReq) as 'qtd', almox.Almoxarife  
	from Almoxarife as almox 
	left join Requisicao as req on req.NAlmox  = almox.NAlmox 
	group by almox.Almoxarife) as result;

-- ex 9

select NumReq as 'Requisição', sum(QtdReq) as 'Maior valor'
from Item_Requisicao 
group by NumReq
order by sum(QtdReq) desc
limit 3;

-- ex 10


