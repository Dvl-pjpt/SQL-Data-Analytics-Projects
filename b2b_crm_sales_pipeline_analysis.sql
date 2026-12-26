create database Dhaval;

Select distinct product from sales_pipeline;

SET SQL_SAFE_UPDATES = 0;
update sales_pipeline
	set product = 'GTX Pro'
    where product = 'GTXPro'
    ;
    
select 
	product,
    sales_price
From products
Where	series = 'GTX'
order by sales_price;

select
	account, sector, employees
from accounts
where office_location = "United States" and employees >= 2000
order by account asc ;

Select * from accounts;

Select 
	account
from accounts
where (subsidiary_of = null or subsidiary_of = "")
	And year_established >= 2000;
    
Select 
	opportunity_id, sales_agent, product, close_value
from sales_pipeline
where deal_stage = 'Won' and close_value > 5000
order by close_value desc;

Select Count(*) from sales_pipeline;

select 
	opportunity_id, sales_agent, product, close_value
from sales_pipeline
where deal_stage = 'won' and close_value > 5000
order by close_value desc;

select 
	deal_stage,
    count(deal_stage) as Total_opportunnites,
	sum(close_value) as total_close_value
from sales_pipeline
group by deal_stage
order by deal_stage;

select * from accounts;

select
	sector,
    round(avg(revenue), 2 ) as average_Revenue,
    Sum(employees) as total_employees
from accounts
group by sector
having count(*) >= 5
order by average_Revenue desc;

select 
	manager,
    regional_office,
    count(sales_agent) as total_sales_agent
from sales_teams
group by manager, regional_office
having count(sales_agent) >5
order by manager;

select 
	st.regional_office,
    sum(sp.close_value) as total_revenue
from sales_teams as st join sales_pipeline as sp using (sales_agent)
where sp.deal_stage = 'Won'
group by st.regional_office
order by total_revenue  desc;

select 
	product,
    sales_price,
    round(avg(close_value), 2) as AVG_price
from sales_pipeline 
	left join products 
			using (product)
where deal_stage = 'won'
group by product, sales_price
order by product;

select 
	manager,
    sum(close_value) as Total_revenue
from (sales_pipeline join sales_teams using (sales_agent)) join accounts using (account)
where sector = 'medical' and deal_stage = 'won'
group by manager
having Total_revenue > 200000
order by Total_revenue desc;

select 
	sales_agent,
    sum(case when deal_stage = 'won' then 1 else 0 end) as won_deal,
    sum(case when deal_stage = 'Lost' then 1 else 0 end) as Lost_deal,
	round(sum(case when deal_stage = 'won' then 1 else 0 end) / count(*) * 100 ,2 ) as Win_rate
from sales_pipeline join sales_teams using (sales_agent)
where deal_stage in ( 'won' , 'Lost' )
group by sales_agent
having count(deal_stage) >= 100
order by Win_rate desc ;

select 
	acc.account
from accounts as acc join sales_pipeline as sp using (account)
where deal_stage != 'won'
;

select * from sales_pipeline where deal_stage != 'won';

select * from accounts;

select 
	subsidiary_of,
    revenue
from accounts as A join accounts as B on account 
where revenue > 3000
having subsidiary_of != null;

SELECT 
    parent.account AS parent_company,
    COUNT(child.account) AS subsidiary_count,
    ROUND(SUM(child.revenue), 2) AS total_subsidiary_revenue
FROM accounts AS child
JOIN accounts AS parent 
    ON child.subsidiary_of = parent.account
GROUP BY parent.account
HAVING SUM(child.revenue) > 3000
ORDER BY total_subsidiary_revenue DESC;

SELECT 
    parent.account AS parent_company,
     COUNT(child.account) AS subsidiary_count
FROM accounts AS child
JOIN accounts AS parent 
    ON child.subsidiary_of = parent.account
GROUP BY parent.account;

select 
	a.sector,
	count(SP.deal_stage) as  Total_closed_deal,
    SUM(case when SP.deal_stage = 'Won'then 1 else 0 end) as Total_Won_deal,
    Total_Won_deal / Total_closed_deal * 100 as Win_Rate,
    round(SUM ( SP.revenue), 2)  as Total_revenue
from sales_pipeline as SP
join accounts as a using (account)
where SP.deal_stage in ('won','Lost')
group by a.sector
having Total_Won_deal >= 300
order by Win_Rate desc;

SELECT 
    a.sector,
    COUNT(SP.deal_stage) AS Total_closed_deal,
    SUM(CASE WHEN SP.deal_stage = 'Won' THEN 1 ELSE 0 END) AS Total_Won_deal,
    ROUND(
        SUM(CASE WHEN SP.deal_stage = 'Won' THEN 1 ELSE 0 END) * 100.0 / COUNT(SP.deal_stage),
    2) AS Win_Rate,
    ROUND(
        SUM(CASE WHEN SP.deal_stage = 'Won' THEN SP.close_value ELSE 0 END),
    2) AS Total_revenue
FROM sales_pipeline AS SP
JOIN accounts AS a USING (account)
WHERE SP.deal_stage IN ('Won', 'Lost')
GROUP BY a.sector
HAVING Total_Won_deal >= 300
ORDER BY Win_Rate DESC;

select 
	A.sector,
    count(SP.deal_stage) as Total_closed_deal,
    sum(case when SP.deal_stage = 'won' then 1 else 0 end) as Total_Won_deal,
    round( sum(case when SP.deal_stage = 'won' then 1 else 0 end) * 100 /  count(SP.deal_stage) ,2 ) as Win_rate,
    round(sum( case when SP.deal_stage = 'Won' then SP.close_value else 0 end), 2) as Total_revenue
from sales_pipeline as SP
join accounts as A using (account)
where SP.deal_stage in ('won', 'Lost')
group by A.sector
Having Total_closed_deal >=300
order by Win_rate Desc;

select	
	ST.regional_office,
    P.series,
    count(SP.deal_stage) as Total_Won_Deals,
    sum(SP.close_value) as Total_actual_revenue,
    Sum(P.sales_price) as Total_expected_list_revenue,
    SUM(SP.close_value) - SUM(P.sales_price) as Revenue_variance
from sales_pipeline as SP
join sales_teams as ST using (sales_agent) 
join products as P using (product)
join accounts as A using (account)
where SP.deal_stage = 'won' and
	office_location = 'United States'
group by ST.regional_office, P.series
having Total_Won_Deals >= 100
order by regional_office asc, total_actual_revenue desc
;

select
	sales_agent, product, deal_stage
from sales_pipeline
where close_value = 0 and product = 'GTX Pro'
;




