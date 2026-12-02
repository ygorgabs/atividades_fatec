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

select mat.DescMatPrima as 'Material', min(req.DtReq)'1ª requisição', max(req.dtReq) as 'Última requisição'
from Requisicao as req 
inner join Item_Requisicao as item on req.NumReq = item.NumReq 
inner join Material as mat on item.CdMat = mat.CdMat 
where mat.DescMatPrima like 'Enxofre'
group by mat.DescMatPrima;

-- ex 11

select mat.DescMatPrima as 'Material', item.QtdReq as 'Qtd requisitada', req.NumReq as 'Número da Requisição', req.DtReq 'Data da requisição' 
from Requisicao as req 
inner join Item_Requisicao as item on req.NumReq = item.NumReq 
inner join Material as mat on item.CdMat = mat.CdMat 
where mat.DescMatPrima like 'Enxofre';

-- ex 12

select mat.DescMatPrima as 'Material', req.DtReq 'Data da requisição' 
from Requisicao as req 
inner join Item_Requisicao as item on req.NumReq = item.NumReq 
inner join Material as mat on item.CdMat = mat.CdMat 
where req.DtReq between '2002-06-01' and '2002-06-02';

-- ex 13 

select sec.Secao as 'Seção', req.NumReq as 'Número da Requisição', mat.DescMatPrima as 'Material', item.QtdReq as 'Qtd requisitada'
from Requisicao as req 
inner join Secao as sec on req.Secao = sec.Secao 
inner join Item_Requisicao as item on req.NumReq = item.NumReq 
inner join Material as mat on item.CdMat = mat.CdMat 
where sec.Secao = 20 AND sec.CCusto = '10A';

-- ex 14

select distinct almox.Almoxarife, cc.CCusto as 'Código do centro de custo', cc.NomeCC 'Nome do centro de custo'
from Requisicao as req 
inner join Almoxarife as almox on req.NAlmox = almox.NAlmox 
inner join Secao as sec on req.Secao = sec.Secao 
inner join CentroCusto as cc on sec.CCusto = cc.CCusto 
where almox.Almoxarife in ('João da Silva','João Antônio');

-- ex 15

select cc.CCusto, cc.NomeCC, s.Secao, s.NomeSecao , r.NumReq, r.DtReq, m.CdMat, m.DescMatPrima, ir.QtdReq, ir.VlrUnit, ir.QtdReq*ir.VlrUnit as 'Vlr',a.NAlmox ,a.Almoxarife 
from Item_Requisicao as ir
inner join Material as m on ir.CdMat = m.CdMat 
inner join Requisicao as r on ir.NumReq = r.NumReq 
inner join Almoxarife as a on r.NAlmox = a.NAlmox 
inner join Secao as s on r.Secao = s.Secao 
inner join CentroCusto as cc on s.CCusto = cc.CCusto 
order by r.DtReq desc;

