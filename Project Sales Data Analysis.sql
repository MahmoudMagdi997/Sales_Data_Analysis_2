create database Sales_Data_Analysis
use Sales_Data_Analysis
go

--Top 10 clients who spent more than 50,000
select Top 10
     CustomerID ,
     CustomerName ,
     sum(NetSales) as TotalNetSales 
from dbo.Sheet1$
group by CustomerID , CustomerName 
having sum(NetSales) > 50000
order by TotalNetSales desc ;

--Monthly Sales from 2020 to 2024 by Region
select 
      Region , 
	  YEAR(OrderDate) as SalesYear ,
	  MONTH(OrderDate) as SalesMonth ,
	  sum(NetSales) as MonthlySales 
from dbo.Sheet1$ 
where YEAR(OrderDate) between 2020 and 2024
group by   Region ,  YEAR(OrderDate)  , MONTH(OrderDate) 
order by SalesYear , SalesMonth ,  Region ; 

--Query showing the ratio of online vs Retail sales.
select 
       SalesChannel , 
	   sum(NetSales) as TotalSales ,
	   ROUND(100.0* sum(NetSales) / sum(sum(NetSales)) over(),2) as SalesPercentage
from dbo.Sheet1$ 
where SalesChannel in ('Online','Retail')
group by SalesChannel

--Employees who achieve more than 120% of the target
select 
       EmployeeID , 
	   sum(NetSales) as TotalNetSales,
	   sum(SalesTarget) as TotalTarget ,
       round(sum(NetSales) * 1.0 /sum(SalesTarget),2) as AchievementRate 
from dbo.Sheet1$ 
group by  EmployeeID 
having sum(NetSales) >=1.2 *sum(SalesTarget)
order by AchievementRate desc;

--Join customers and employees to view the average earnings of each employee from their customers.
select 
       s.EmployeeID ,
	   s.CustomerID , 
	   c.CustomerName ,
	   avg(s.Profit) as AvgProfitPerCustomer
from dbo.Sheet1$ s 
join ( 
      select distinct CustomerID ,CustomerName 
	  from dbo.Sheet1$ ) c 
      on s.CustomerID = c.CustomerID 
GROUP BY  s.EmployeeID , s.CustomerID , c.CustomerName 
ORDER BY EmployeeID , AvgProfitPerCustomer DESC ;
























