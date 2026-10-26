CREATE DATABASE CASESTUDY1
USE CASESTUDY1

SELECT *FROM FACT 
SELECT *FROM LOCATION 
SELECT *FROM PRODUCT 
----IMPORT OF FILES SUCCESSFUL 

--TASK 1
select count(distinct state ) as no_ofstates
from location
--TASK2
select count(*) as regulartype
from product 
where type='regular'
--TASK 3
select sum(marketing) as total
from fact 
where productId = 1
--TASK4
select min(sales) as minsales
from fact
--TASK5
select max(cogs) as maxcogs 
from fact
--TASK6
select *from product 
where product_type ='coffee'
--TASK7
select *from fact 
where total_expenses>40
--TASK8
select avg(sales) as avgsales
from fact 
where area_code= 719
--TASK9
 select sum(f.profit)as totalprofit
 from fact as f 
 join location as l 
 on f.area_code = l.area_code
 where l.state ='colorado'
--TASK10
select avg(inventory) as avginventory
from fact 
group by productid
--TASK11
 select distinct state 
 from location 
 group by state 
--TASK12
select avg(budget_margin) as avgmargin ,productId
from fact 
group by productid
having avg(budget_margin) >100
--TASK13
SELECT SUM(SALES) AS TOTAL_SALES 
FROM FACT 
WHERE DATE= '2010-01-01'
--TASK14
SELECT AVG(TOTAL_EXPENSES)AS AVGEXPENSE ,ProductId,DATE
FROM FACT 
GROUP BY DATE,ProductId
--TASK15
SELECT F.DATE, F.PRODUCTiD, P.PRODUCT_TYPE, P.PRODUCT , F.SALES ,F.PROFIT , L.STATE , L.AREA_CODE
FROM FACT AS F 
JOIN LOCATION AS L ON F.AREA_CODE= L.AREA_CODE
JOIN PRODUCT AS P ON F.PRODUCTiD = P.PRODUCTiD
--TASK16
SELECT SALES , PRODUCTID,
DENSE_RANK()OVER  (ORDER BY SALES DESC ) AS SALESRANK
FROM FACT
--TASK17
SELECT L.STATE , SUM(F.PROFIT) AS TOT_PROF , SUM(F.SALES) AS TOT_SALES
FROM FACT AS F 
JOIN LOCATION AS L ON 
F.AREA_CODE = L.AREA_CODE 
GROUP BY L.STATE 
--TASK18
SELECT L.STATE , SUM(F.PROFIT)AS TOTPROF, SUM(F.SALES)AS TOTSLS , P.PRODUCT
FROM FACT AS F 
JOIN LOCATION AS L ON F.Area_Code= L.Area_Code
JOIN PRODUCT AS P ON F.PRODUCTID = P.PRODUCTID
GROUP BY L.STATE , P.PRODUCT
--TASK19
SELECT SALES ,
SALES * 1.05 AS INCREASED_SALES 
FROM FACT 
--TASK20
select top 1  f.productid ,p.product_type ,f.profit 
from fact as f 
join product as p on
f.productid = p.productid
order by f.profit  desc
--TASK21
create procedure getProductbytype 
@ptype varchar(50)
as 
begin 
select *
from product where 
product_type = @ptype 
end 

exec getProductbytype 'coffee'
 
--TASK22
select *,
case 
when total_expenses < 60 then 'profit'
else 'loss'
end as status 
from fact

 --TASK23
 select datename(week,date)as week  , productid, sum(sales) as totsales 
 from fact 
 group by rollup(datename(week,date),productid)

 --TASK24
 select area_code from fact 
 union 
 select area_code from location
 select area_code from fact 
 intersect 
 select area_code from location 

 --TASK25
 create function getproducttype(@pid int )
 returns varchar(50)
 as 
 begin 
 declare @ptype varchar(50)
 select @ptype = [product_type]
 from product
 where productid = @pid
 return @ptype 
 end 

 SELECT dbo.GetProductType(1) AS ProductType 

  --TASK26
  begin tran 
  update product 
  set product_type ='tea'
  where productid =1
  rollback

   --TASK27
   select date ,productid , sales 
   from fact 
   where total_expenses between 100 and 200

    --TASK28
    delete from product 
    where type='regular'

     --TASK29
     select ascii(substring(product,5,1)) as asciival
     from product 
   