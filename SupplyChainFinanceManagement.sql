create database SupplyChainFinanceManagement
use SupplyChainFinanceManagement


-- 1. Customer Dimension
CREATE TABLE dim_customer (
    customer_code INT PRIMARY KEY,
    customer VARCHAR(150),
    platform VARCHAR(50),
    channel VARCHAR(50),
    market VARCHAR(50),
    sub_zone VARCHAR(50),
    region VARCHAR(50)
);

-- 2. Product Dimension
CREATE TABLE dim_product (
    product_code VARCHAR(45) PRIMARY KEY,
    division VARCHAR(150),
    segment VARCHAR(50),
    category VARCHAR(50),
    product VARCHAR(200),
    variant VARCHAR(50)
);

-- 3. Forecast Monthly Fact
CREATE TABLE fact_forecast_monthly (
    date DATE,
    fiscal_year int,
    product_code VARCHAR(45),
    customer_code INT,
    forecast_quantity INT,
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);

-- 4. Freight Cost Fact
CREATE TABLE fact_freight_cost (
    market VARCHAR(40),
    fiscal_year int,
    freight_pct DECIMAL(5,4),
    other_cost_pct DECIMAL(5,4)
);

-- 5. Gross Price Fact
CREATE TABLE fact_gross_price (
    product_code VARCHAR(45),
    fiscal_year int,
    gross_price DECIMAL(15,4),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);

-- 6. Manufacturing Cost Fact
CREATE TABLE fact_manufacturing_cost (
    product_code VARCHAR(45),
    cost_year int,
    manufacturing_cost DECIMAL(15,4),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);

-- 7. Post-Invoice Deductions Fact
CREATE TABLE fact_post_invoice_deductions (
    customer_code INT,
    product_code VARCHAR(45),
    date DATE,
    discounts_pct DECIMAL(5,4),
    other_deductions_pct DECIMAL(5,4),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);

-- 8. Pre-Invoice Deductions Fact
CREATE TABLE fact_pre_invoice_deductions (
    customer_code INT,
    fiscal_year int,
    pre_invoice_discount_pct DECIMAL(5,4),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code)
);

-- 9. Monthly Sales Fact
CREATE TABLE fact_sales_monthly (
    date DATE,
    product_code VARCHAR(45),
    customer_code INT,
    sold_quantity INT,
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);

INSERT INTO dim_customer (customer_code, customer, platform, channel, market, sub_zone, region) VALUES
(70020104, 'Atliq e Store', 'E-Commerce', 'Direct', 'Austria', 'NE', 'EU'),
(70021096, 'Atliq e Store', 'E-Commerce', 'Direct', 'United Kingdom', 'NE', 'EU'),
(70022084, 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'USA', 'NA', 'NA'),
(70022085, 'Atliq e Store', 'E-Commerce', 'Direct', 'USA', 'NA', 'NA'),
(70023031, 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'Canada', 'NA', 'NA'),
(70023032, 'Atliq e Store', 'E-Commerce', 'Direct', 'Canada', 'NA', 'NA'),
(70026206, 'Atliq e Store', 'E-Commerce', 'Direct', 'Mexico', 'LATAM', 'LATAM'),
(70027208, 'Atliq e Store', 'E-Commerce', 'Direct', 'Brazil', 'LATAM', 'LATAM'),
(80001019, 'Neptune', 'Brick & Mortar', 'Distributor', 'China', 'ROA', 'APAC'),
(80006154, 'Synthetic', 'Brick & Mortar', 'Distributor', 'Philippines', 'ROA', 'APAC'),
(80006155, 'Novus', 'Brick & Mortar', 'Distributor', 'Philippines', 'ROA', 'APAC');


INSERT INTO fact_freight_cost (market, fiscal_year, freight_pct, other_cost_pct) VALUES
('Germany', 2020, 0.0226, 0.0060),
('Germany', 2021, 0.0226, 0.0060),
('Germany', 2022, 0.0226, 0.0060),
('India', 2018, 0.0244, 0.0026),
('India', 2019, 0.0219, 0.0057),
('India', 2020, 0.0309, 0.0029),
('India', 2021, 0.0309, 0.0029),
('India', 2022, 0.0309, 0.0029),
('Indonesia', 2018, 0.0190, 0.0042),
('Indonesia', 2019, 0.0187, 0.0052),
('Indonesia', 2020, 0.0195, 0.0023);


INSERT INTO fact_forecast_monthly (date, fiscal_year, product_code, customer_code, forecast_quantity) VALUES
('2017-09-01', 2018, 'A1919150403', 70020104, 18),
('2017-09-01', 2018, 'A1920150404', 70021096, 11),
('2017-09-01', 2018, 'A2020150501', 70022084, 9),
('2017-09-01', 2018, 'A2020150502', 70022085, 6),
('2017-09-01', 2018, 'A2021150503', 70023031, 5),
('2017-09-01', 2018, 'A2118150104', 70023032, 6),
('2017-09-01', 2018, 'A2118150101', 70026206, 4),
('2017-09-01', 2018, 'A2118150102', 70027208, 7),
('2017-09-01', 2018, 'A2118150103', 80001019, 7),
('2017-09-01', 2018, 'A2118150104', 80006154, 8),
('2017-09-01', 2018, 'A2118150105', 80006155, 5);





INSERT INTO fact_gross_price (product_code, fiscal_year, gross_price) VALUES
('A2118150101', 2018, 15.3952),
('A2118150101', 2019, 14.4392),
('A2118150101', 2020, 16.2323),
('A2118150101', 2021, 19.0573),
('A2118150102', 2018, 19.5875),
('A2118150102', 2019, 18.5595),
('A2118150102', 2020, 19.8577),
('A2118150102', 2021, 21.4565),
('A2118150103', 2018, 19.3630),
('A2118150103', 2019, 19.3442),
('A2118150103', 2020, 22.1317);




INSERT INTO fact_manufacturing_cost (product_code, cost_year, manufacturing_cost) VALUES
('A2118150101', 2018, 4.6190),
('A2118150101', 2019, 4.2033),
('A2118150101', 2020, 5.0207),
('A2118150101', 2021, 5.5172),

('A2118150102', 2018, 5.6036),
('A2118150102', 2019, 5.3235),
('A2118150102', 2020, 5.7180),
('A2118150102', 2021, 6.2835),

('A2118150103', 2018, 5.9469),
('A2118150103', 2019, 5.5306),
('A2118150103', 2020, 6.3264);


INSERT INTO fact_post_invoice_deductions (customer_code, product_code, date, discounts_pct, other_deductions_pct) VALUES
(70020104, 'A2118150101', '2017-09-01', 0.2660, 0.0719),
(70020104, 'A2118150101', '2017-10-01', 0.3090, 0.0976),
(70020104, 'A2118150101', '2017-11-01', 0.3313, 0.0752),
(70020104, 'A2118150101', '2018-01-01', 0.2958, 0.0720),
(70020104, 'A2118150101', '2018-02-01', 0.3208, 0.0793),
(70020104, 'A2118150101', '2018-03-01', 0.2635, 0.1007),
(70020104, 'A2118150101', '2018-05-01', 0.2231, 0.0820),
(70020104, 'A2118150101', '2018-06-01', 0.3020, 0.0791),
(70020104, 'A2118150101', '2018-07-01', 0.3123, 0.0929),
(70020104, 'A2118150101', '2018-09-01', 0.1530, 0.1288),
(70020104, 'A2118150101', '2018-10-01', 0.1363, 0.1542);



INSERT INTO fact_pre_invoice_deductions (customer_code, fiscal_year, pre_invoice_discount_pct) VALUES
(70020104, 2018, 0.0824),
(70020104, 2019, 0.0777),
(70020104, 2020, 0.0735),
(70020104, 2021, 0.0703),
(70020104, 2022, 0.1057),
(70021096, 2018, 0.2956),
(70021096, 2019, 0.2577),
(70021096, 2020, 0.2255),
(70021096, 2021, 0.2061),
(70021096, 2022, 0.2931);

INSERT INTO fact_sales_monthly (date, product_code, customer_code, sold_quantity) VALUES
('2017-09-01', 'A2118150101', 70020104, 120),
('2017-09-01', 'A2118150101', 70021096, 95),
('2017-09-01', 'A2118150102', 70022084, 80),
('2017-09-01', 'A2118150103', 70022085, 60),
('2017-09-01', 'A2118150101', 70023031, 45),
('2017-09-01', 'A2118150102', 70023032, 50),
('2017-09-01', 'A2118150103', 70026206, 40),
('2017-09-01', 'A2118150104', 70027208, 70),
('2017-09-01', 'A2118150105', 80001019, 65),
('2017-09-01', 'A2118150101', 80006154, 75);

INSERT INTO dim_product (product_code, division, segment, category, product, variant) VALUES
('A1919150403', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Plus 2'),
('A1920150404', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Premium'),
('A2020150501', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Standard'),
('A2020150502', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 1'),
('A2021150503', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 2'),
('A2021150504', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Premium'),
('A2118150101', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1'),
('A2118150102', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 2'),
('A2118150103', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 1'),
('A2118150104', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 2'),
('A2118150105', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Premium 1');


select * from dim_customer
select * from dim_product
select * from fact_forecast_monthly
select * from fact_freight_cost
select * from fact_gross_price
select * from fact_manufacturing_cost
select * from fact_post_invoice_deductions
select * from fact_pre_invoice_deductions
select * from  fact_sales_monthly

insert into dim_product
VALUES ('A0118150101', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1');

INSERT INTO dim_product (product_code, division, segment, category, product, variant) VALUES
('A0118150103', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 1'),
('A0118150104', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 2'),
('A0118150105', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Premium 1');
INSERT INTO dim_product (product_code, division, segment, category, product, variant) VALUES
('A0118150101', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1'),
('A0118150102', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 2');

--Task 3---
--Q1) Assume calendar_date is '2023-07-15'. Apply the function to 
--this date and explain what value it will return as the fiscal year.
select
case
     When Month('2023-07-15')>=4
     Then Year('2023-07-15')
     Else Year('2023-07-15')-1
End as Fiscal_Year

--2) Analyzing Gross Sales: Monthly Product Transactions 
--Report Write a Query for making report on monthly product 
--transactions, including details such as date, product code, 
--product name, variant, sold quantity, gross price, and gross price 
--total. The query should involves joining several tables and 
--filtering results based on customer code and fiscal year.
Select 
s.date,p.product_code,p.category,p.variant,s.sold_quantity,g.gross_price,Sum(g.gross_price) as Total_gross_price,s.customer_code,
case
    When month (s.date)>=4 Then Year(s.date)
    Else Year (s.date)-1
End as Fiscal_year

from dim_product p join fact_gross_price g 
on p.product_code = g.product_code join fact_sales_monthly s on g.product_code = s.product_code 
Group by 
s.date,p.product_code,p.category,p.variant,s.sold_quantity,g.gross_price,s.customer_code,
CASE WHEN MONTH(s.date) >= 4 THEN YEAR(s.date) ELSE YEAR(s.date) - 1 END;


--Task-4

--Sales Trend Analysis:Query the fact_monthly_sales table to identify the monthly sales trend for each product. 
--How do the sales volumes fluctuate over time?
select 
month(Date) as Months, sold_quantity,
lag(sold_quantity,1)over(order by month(Date)) as prev_month_sales,
lead(sold_quantity,1)over(order by month(date)) as next_month_sales
from fact_sales_monthly


--Customer Segmentation:
--Utilizing the dim_customer table, segment customers based on 
--their purchasing behavior. Which customer segments contribute 
--the most to sales revenue?
SELECT 
    customer, 
    SUM(f.sold_quantity * g.gross_price) AS total_revenue
FROM dim_customer c
JOIN fact_sales_monthly f
    ON c.customer_code = f.customer_code
    join fact_gross_price g on f.product_code = g.product_code
GROUP BY c.customer
ORDER BY total_revenue DESC;


--Product Performance Comparison:
--Compare the performance of products in terms of sales quantity 
--and revenue generated. Which products are the top performers, 
--and which ones need improvement?
select * from dim_product
select * from fact_gross_price
select * from  fact_sales_monthly

SELECT 
    p.product, 
    SUM(f.sold_quantity) AS total_quantity,
    SUM(f.sold_quantity * g.gross_price) AS total_revenue
FROM dim_product p
JOIN fact_sales_monthly f
    ON p.product_code = f.product_code
JOIN fact_gross_price g 
    ON f.product_code = g.product_code 
    
GROUP BY p.product
ORDER BY total_revenue DESC;

--Market Expansion Opportunities:
--Analyze the fact_forecast_monthly table to identify potential 
--market expansion opportunities. Which markets show the highest 
--forecasted demand growth?
select * from fact_forecast_monthly
select * from fact_freight_cost
SELECT 
    f.market,
    SUM(m.forecast_quantity) AS total_forecast_quantity
FROM fact_forecast_monthly m
JOIN fact_freight_cost f
    ON m.fiscal_year = f.fiscal_year 
     
GROUP BY f.market
ORDER BY total_forecast_quantity DESC;

Select  f.market , SUM(m.forecast_quantity) AS total_forecast_quantity from fact_freight_cost f join fact_forecast_monthly m on 
m.fiscal_year = f.fiscal_year 
GROUP BY f.market
ORDER BY total_forecast_quantity DESC;

----Cost Analysis:
--Calculate the total manufacturing cost for each product and 
--compare it with the gross price to determine profitability. Which 
--products have the highest profit margins?
SELECT 
    p.product,
    SUM(f.sold_quantity * g.gross_price) AS total_revenue,
    SUM(f.sold_quantity * m.manufacturing_cost) AS total_manufacturing_cost,
    SUM(f.sold_quantity * (g.gross_price - m.manufacturing_cost)) AS total_profit,
    ROUND(
        SUM(f.sold_quantity * (g.gross_price - m.manufacturing_cost)) 
        / SUM(f.sold_quantity * g.gross_price) * 100, 2
    ) AS profit_margin_percentage
FROM dim_product p
JOIN fact_sales_monthly f 
    ON p.product_code = f.product_code
JOIN fact_gross_price g 
    ON f.product_code = g.product_code 
   
JOIN fact_manufacturing_cost m 
    ON f.product_code = m.product_code 
   
GROUP BY p.product
ORDER BY profit_margin_percentage DESC;

--Discount Impact Analysis:
--Assess the impact of pre-invoice discounts on sales revenue. 
--How do varying discount levels affect overall revenue and 
--customer retention?
select * from fact_pre_invoice_deductions
select * from  fact_sales_monthly
select * from fact_gross_price
select * from dim_customer

SELECT 
    c.customer,
    i.pre_invoice_discount_pct,
    SUM(s.sold_quantity * g.gross_price) AS gross_revenue,
    SUM(s.sold_quantity * g.gross_price * (1 - i.pre_invoice_discount_pct/100)) AS net_revenue,
    ROUND(
        SUM(s.sold_quantity * g.gross_price * (1 - i.pre_invoice_discount_pct/100)) 
        / SUM(s.sold_quantity * g.gross_price) * 100, 2
    ) AS revenue_retained_pct
FROM fact_pre_invoice_deductions i
JOIN fact_sales_monthly s 
    ON s.customer_code = i.customer_code 
   
JOIN fact_gross_price g 
    ON g.product_code = s.product_code 
   
JOIN dim_customer c 
    ON c.customer_code = i.customer_code
GROUP BY c.customer, i.pre_invoice_discount_pct
ORDER BY net_revenue DESC;


---Market-specific Freight Costs:
--Determine the average freight costs for different markets over 
--the years. Are there any noticeable trends or outliers in freight expenses?
select * from fact_freight_cost
select * from  fact_sales_monthly
select * from fact_forecast_monthly
select f.market,avg(f.freight_pct)as average_freight,
YEAR(m.date) as Years from fact_sales_monthly m join fact_forecast_monthly o on m.date = o.date
join fact_freight_cost f on f.fiscal_year = o.fiscal_year
group by Year(m.date) ,f.market
order by average_freight desc

--Seasonal Sales Patterns:
--Explore the fact_monthly_sales table to identify seasonal sales 
--patterns. How do sales volumes vary throughout the year, and 
--are there any recurring trends?

select * from fact_freight_cost
select * from  fact_sales_monthly
select * from fact_forecast_monthly

select sum(sold_quantity) as total_sold_quantity ,
YEAR(date) as Years,month(date) as months
from fact_sales_monthly
group by YEAR(date), month(date) order by year(date),month(date)

--Customer Loyalty Analysis:
--Analyze customer purchase frequency and retention rates over 
--time. Which customers exhibit the highest levels of loyalty, and 
--how can their behavior be leveraged for targeted marketing campaigns?
SELECT 
    c.customer,
    COUNT(DISTINCT YEAR(s.date)) AS active_years,
    COUNT(DISTINCT MONTH(s.date)) AS active_months,
    SUM(s.sold_quantity) AS total_quantity,
    SUM(s.sold_quantity * g.gross_price) AS total_revenue
FROM dim_customer c

JOIN fact_sales_monthly s 
    ON c.customer_code = s.customer_code
JOIN fact_gross_price g 
    ON s.product_code = g.product_code 
   
GROUP BY c.customer
ORDER BY active_years DESC, active_months DESC, total_revenue DESC;

---Forecast Accuracy Evaluation:
--Evaluate the accuracy of sales forecasts by comparing forecasted 
--quantities with actual sales data. Are there any significant 
--discrepancies, and how can forecast models be improved?
select * from fact_freight_cost
select * from  fact_sales_monthly
select * from fact_forecast_monthly

SELECT 
    m.market,
    o.product_code,
    YEAR(o.date) AS year,
    MONTH(o.date) AS month,
    SUM(o.forecast_quantity) AS forecasted_quantity,
    SUM(s.sold_quantity) AS actual_quantity,
    SUM(s.sold_quantity) - SUM(o.forecast_quantity) AS variance,
    ROUND(
        (SUM(s.sold_quantity) - SUM(o.forecast_quantity)) * 100.0 / NULLIF(SUM(o.forecast_quantity),0), 2
    ) AS variance_pct
FROM fact_forecast_monthly o
JOIN fact_sales_monthly s 
    ON o.product_code = s.product_code 
   AND o.date = s.date
join fact_freight_cost m on m.fiscal_year = o.fiscal_year
   
GROUP BY m.market, o.product_code, YEAR(o.date), MONTH(o.date)
ORDER BY 
    ROUND(
        (SUM(s.sold_quantity) - SUM(o.forecast_quantity)) * 100.0 
        / NULLIF(SUM(o.forecast_quantity),0), 2
    ) DESC;

---Channel Performance Assessment:
--Compare sales performance across different sales channels (e.g., 
--E-Commerce vs. Brick & Mortar). Which channels are most 
--effective in driving sales, and are there any opportunities for optimization?

SELECT 
    c.channel,
    SUM(s.sold_quantity * g.gross_price) AS total_revenue,
    SUM(s.sold_quantity) AS total_units
FROM fact_sales_monthly s
JOIN dim_customer c 
    ON s.customer_code = c.customer_code
JOIN fact_gross_price g 
    ON s.product_code = g.product_code 
   
GROUP BY c.channel
ORDER BY total_revenue DESC;

---Geographical Sales Distribution:
--Analyze sales distribution across different geographical regions. 
--How does sales performance vary by region, and are there any 
--emerging markets worth focusing on?

select c.region,Sum(s.sold_quantity) as total_sold_quantity,sum (s.sold_quantity * g.gross_price)as total_revenue,c.market
from dim_customer c join fact_sales_monthly s on c.customer_code = s.customer_code join fact_gross_price g on 
s.product_code = g.product_code
Group by c.region, c.market
order by total_revenue Desc

--Customer Acquisition Cost Analysis:
--Calculate the customer acquisition cost (CAC) for each market 
--and channel. Which acquisition channels provide the highest 
--return on investment (ROI), and where should resources be 
--allocated for customer acquisition?

with Acquisition_Cost As (
select c.market,c.channel,
Sum(pre.pre_invoice_discount_pct)+Sum(post.discounts_pct) as total_acquisition_cost
from dim_customer c join fact_pre_invoice_deductions pre on c.customer_code = pre.customer_code
join fact_post_invoice_deductions post on c.customer_code = post.customer_code
group by c.market,c.channel),
new_customers as (
select  c.market,c.channel,count(distinct c.customer_code) as new_customers  from dim_customer c
group by c.market,c.channel)
SELECT a.market, a.channel, a.total_acquisition_cost, n.new_customers, ROUND(a.total_acquisition_cost * 1.0 / n.new_customers, 2)
AS CAC FROM Acquisition_Cost a JOIN new_customers n ON a.market = n.market AND a.channel = n.channel ORDER BY CAC ASC;

--ROI
WITH acquisition_cost AS (select c.market,c.channel,
Sum(pre.pre_invoice_discount_pct)+Sum(post.discounts_pct) as total_acquisition_cost
from dim_customer c join fact_pre_invoice_deductions pre on c.customer_code = pre.customer_code
join fact_post_invoice_deductions post on c.customer_code = post.customer_code
group by c.market,c.channel),
new_customers AS (select  c.market,c.channel,count(distinct c.customer_code) as new_customers  from dim_customer c
group by c.market,c.channel),
revenue AS (
    SELECT 
        c.market,
        c.channel,
        SUM(s.sold_quantity * g.gross_price) AS total_revenue
    FROM dim_customer c
    JOIN fact_sales_monthly s 
        ON c.customer_code = s.customer_code
    JOIN fact_gross_price g 
        ON s.product_code = g.product_code
    GROUP BY c.market, c.channel
)
SELECT 
    a.market,
    a.channel,
    a.total_acquisition_cost,
    n.new_customers,
    ROUND(a.total_acquisition_cost * 1.0 / n.new_customers, 2) AS CAC,
    r.total_revenue,
    ROUND(r.total_revenue / (a.total_acquisition_cost * 1.0), 2) AS ROI
FROM acquisition_cost a
JOIN new_customers n 
    ON a.market = n.market AND a.channel = n.channel
JOIN revenue r 
    ON a.market = r.market AND a.channel = r.channel
ORDER BY ROI DESC;

----Product Mix Optimization:
--Determine the optimal product mix based on sales volume, 
--profitability, and market demand. How can product portfolios be 
--adjusted to maximize overall revenue?

WITH product_sales AS (
    SELECT 
        p.product_code,
        p.category,
        SUM(s.sold_quantity) AS total_units,
        SUM(s.sold_quantity * g.gross_price) AS gross_sales
    FROM dim_product p
    JOIN fact_sales_monthly s ON p.product_code = s.product_code
    JOIN fact_gross_price g ON p.product_code = g.product_code
    GROUP BY p.product_code,p.category
),
net_profit AS (
    SELECT 
        p.product_code,
        SUM((s.sold_quantity * g.gross_price) 
            - pre.pre_invoice_discount_pct 
            - post.discounts_pct 
            - m.manufacturing_cost) AS gross_margin
    FROM dim_product p
    JOIN fact_sales_monthly s ON p.product_code = s.product_code
    JOIN fact_gross_price g ON p.product_code = g.product_code
    JOIN fact_pre_invoice_deductions pre ON s.customer_code = pre.customer_code
    JOIN fact_post_invoice_deductions post ON p.product_code = post.product_code
    JOIN fact_manufacturing_cost m ON p.product_code = m.product_code
    GROUP BY p.product_code
),
forecast_demand AS (
    SELECT 
        product_code,
        SUM(forecast_quantity) AS forecast_qty
    FROM fact_forecast_monthly
    GROUP BY product_code
)
SELECT 
    ps.product_code,
    ps.total_units,
    np.gross_margin,
    fd.forecast_qty,
    ROUND(np.gross_margin * 1.0 / ps.total_units, 2) AS profit_per_unit,
    ROUND(ps.total_units * 1.0 / fd.forecast_qty, 2) AS demand_ratio
FROM product_sales ps
JOIN net_profit np ON ps.product_code = np.product_code
JOIN forecast_demand fd ON ps.product_code = fd.product_code
ORDER BY np.gross_margin DESC;


--Customer Lifetime Value Calculation:
--Calculate the customer lifetime value (CLV) for each customer 
--segment. Which segments are the most valuable in terms of 
--long-term revenue generation?
WITH net_sales AS (
    SELECT 
        p.segment,
        c.customer_code,
        p.product_code,
        SUM(s.sold_quantity * g.gross_price 
            - pre.pre_invoice_discount_pct 
            - post.discounts_pct) AS net_sales
    FROM dim_customer c
    JOIN fact_sales_monthly s ON c.customer_code = s.customer_code
    JOIN fact_gross_price g ON s.product_code = g.product_code
    JOIN fact_pre_invoice_deductions pre ON c.customer_code = pre.customer_code
    JOIN fact_post_invoice_deductions post ON c.customer_code = post.customer_code
    join dim_product p on s.product_code = p.product_code
    GROUP BY p.segment, c.customer_code,p.product_code
),
gross_margin AS (
    SELECT 
        ns.segment,
       ns.customer_code,
        ns.net_sales - SUM(m.manufacturing_cost) AS margin
    FROM net_sales ns
    JOIN fact_manufacturing_cost m ON ns.product_code = m.product_code
    GROUP BY ns.segment, ns.customer_code, ns.net_sales
),
purchase_frequency AS (
    SELECT 
        p.segment,
        c.customer_code,
        COUNT(DISTINCT f.fiscal_year) AS purchase_frequency
    FROM dim_customer c
    JOIN fact_forecast_monthly f ON c.customer_code = f.customer_code
    join dim_product p on p.product_code = f.product_code
    GROUP BY p.segment, c.customer_code
)
SELECT 
    gm.segment,
    AVG(gm.margin) AS avg_margin,
    AVG(pf.purchase_frequency) AS avg_frequency,
    AVG(3) AS avg_lifespan, -- assume 3 years as baseline
    ROUND(AVG(gm.margin) * AVG(pf.purchase_frequency) * AVG(3), 2) AS CLV
FROM gross_margin gm
JOIN purchase_frequency pf ON gm.customer_code = pf.customer_code
GROUP BY gm.segment
ORDER BY CLV DESC;



--Marketing Campaign Effectiveness:
--Evaluate the effectiveness of marketing campaigns in driving 
--sales and brand awareness. Which campaigns have yielded the 
--highest return on investment, and how can future campaigns be 
--optimized for better results?
WITH campaign_sales AS (
    SELECT 
        c.customer_code,
        c.customer,
        c.channel,
        SUM(s.sold_quantity * g.gross_price) AS campaign_revenue
    FROM dim_customer c
    JOIN fact_sales_monthly s ON c.customer_code = s.customer_code
    JOIN fact_gross_price g ON s.product_code = g.product_code
    GROUP BY c.customer_code, c.customer, c.channel
),
campaign_costs AS (
    SELECT 
        c.customer_code,
        c.customer,
        c.channel,
        SUM(pre.pre_invoice_discount_pct) + SUM(post.discounts_pct) AS campaign_cost
    FROM dim_customer c
    JOIN fact_pre_invoice_deductions pre ON c.customer_code = pre.customer_code
    JOIN fact_post_invoice_deductions post ON c.customer_code = post.customer_code
    GROUP BY c.customer_code, c.customer, c.channel
)
SELECT 
    cs.customer,
    cs.channel,
    cs.campaign_revenue,
    cc.campaign_cost,
    ROUND((cs.campaign_revenue - cc.campaign_cost) * 1.0 / cc.campaign_cost, 2) AS ROI
FROM campaign_sales cs
JOIN campaign_costs cc 
    ON cs.customer_code = cc.customer_code
ORDER BY ROI DESC;


select * from dim_customer
select * from dim_product
select * from fact_forecast_monthly
select * from fact_freight_cost
select * from fact_gross_price
select * from fact_manufacturing_cost
select * from fact_post_invoice_deductions
select * from fact_pre_invoice_deductions
select * from  fact_sales_monthly

--Task-5
--1. Define a user-defined function to calculate the total forecasted quantity for a given product and fiscal year.

CREATE FUNCTION getForecastQuantity (
    @product_code varchar(20),
    @fiscal_year INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total_forecast_quantity INT;

    SELECT @total_forecast_quantity = ISNULL(SUM(forecast_quantity), 0)
    FROM fact_forecast_monthly
    WHERE product_code = @product_code
      AND fiscal_year = @fiscal_year;

    RETURN @total_forecast_quantity;
END;

alter FUNCTION getForecastQuantity (
    @product_code varchar(20),
    @fiscal_year INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total_forecast_quantity INT;

    SELECT @total_forecast_quantity = ISNULL(SUM(forecast_quantity), 0)
    FROM fact_forecast_monthly
    WHERE product_code = @product_code
      AND fiscal_year = @fiscal_year;

    RETURN @total_forecast_quantity;
END;

SELECT dbo.getForecastQuantity('A1919150403', 2018) AS TotalForecastQty;

--2. Write a query to find the customers who made purchases 
--exceeding the average monthly sales quantity across all products.

 SELECT 
    MONTH(s.date) AS month_sales,
    c.customer_code,
    SUM(s.sold_quantity) AS total_quantity
FROM dim_customer c 
JOIN fact_sales_monthly s 
    ON c.customer_code = s.customer_code
GROUP BY c.customer_code, MONTH(s.date)
HAVING SUM(s.sold_quantity) > (
    SELECT AVG(monthly_sales_quantity)
    FROM (
        SELECT SUM(s.sold_quantity) AS monthly_sales_quantity
        FROM fact_sales_monthly s
        GROUP BY MONTH(s.date)
    ) AS sub
);


--3. Create a stored procedure to update the gross price of a product for a specific fiscal year.
CREATE PROCEDURE UpdateGrossPrice
    @product_code INT,
    @fiscal_year INT,
    @new_gross_price DECIMAL(10,2)
AS
BEGIN
    UPDATE fact_gross_price
    SET gross_price = @new_gross_price
    WHERE product_code = @product_code
      AND fiscal_year = @fiscal_year;
END;

EXEC GetCustomerSales @product_code = 101;


Alter PROCEDURE UpdateGrossPrice
    @product_code varchar(20),
    @fiscal_year INT,
    @new_gross_price DECIMAL(10,2)
AS
BEGIN
    UPDATE fact_gross_price
    SET gross_price = @new_gross_price
    WHERE product_code = @product_code
      AND fiscal_year = @fiscal_year;
END;
EXEC UpdateGrossPrice @product_code = A0118150101;

--4. Implement a trigger that automatically inserts a record into 
--the audit log table whenever a new entry is added to the sales table.

-- 9. Monthly Sales Fact


CREATE TRIGGER New_log_sales
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    INSERT INTO fact_sales_log (date, product_code, customer_code, sold_quantity)
    SELECT 
        i.date, 
        i.product_code, 
        i.customer_code, 
        i.sold_quantity
    FROM inserted i;
END;
---5. Use a window function to rank products based on their monthly sales quantity, partitioned by fiscal year
select * from  fact_sales_monthly
select * from fact_forecast_monthly
select
Month(s.date) As Month,
s.product_code,
s.sold_quantity,
f.fiscal_year,
Rank() over (  partition by f.fiscal_year order by sold_quantity Desc) as product_rank
from fact_sales_monthly s join fact_forecast_monthly f on s.customer_code = f.customer_code

---6. Utilize the STRING_AGG function to concatenate the 
--names of all customers who purchased a specific product 
--within a given timeframe.

SELECT 
    s.product_code,
    f.fiscal_year,
    STRING_AGG(c.customer, ', ') 
        WITHIN GROUP (ORDER BY c.customer) AS customer_list
FROM fact_sales_monthly s
JOIN dim_customer c 
    ON s.customer_code = c.customer_code
JOIN fact_forecast_monthly f 
    ON s.customer_code = f.customer_code
WHERE s.product_code = 'A1919150403'              -- specific product
  AND s.date = '2017-09-01' -- timeframe
GROUP BY s.product_code, f.fiscal_year;


select * from dim_product
select * from fact_forecast_monthly

---7. Develop a user-defined function that calculates the total 
--manufacturing cost for a product over a specified range of 
--years, using a subquery to retrieve the necessary data.
select * from dim_customer
select * from dim_product
select * from fact_forecast_monthly
select * from fact_freight_cost
select * from fact_gross_price
select * from fact_manufacturing_cost
select * from fact_post_invoice_deductions
select * from fact_pre_invoice_deductions
select * from  fact_sales_monthly

CREATE FUNCTION gettotalmanufacturingcost (
    @product_code varchar(20),
    @cost_year INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total_manufacturing_cost int;

    SELECT @total_manufacturing_cost = ISNULL(SUM(manufacturing_cost), 0)
    FROM fact_manufacturing_cost
    WHERE product_code = @product_code
      AND cost_year = @cost_year;

    RETURN @total_manufacturing_cost;
END;
SELECT dbo.gettotalmanufacturingcost('A2118150102', 2018) AS Totalmanufacturingcost;


alter FUNCTION gettotalmanufacturingcost (
    @product_code varchar(20),
    @cost_year INT
)
RETURNS float
AS
BEGIN
    DECLARE @total_manufacturing_cost float;

    SELECT @total_manufacturing_cost = isnull(SUM(manufacturing_cost),0)
    FROM fact_manufacturing_cost
    WHERE product_code = @product_code
      AND cost_year = @cost_year;

    RETURN @total_manufacturing_cost;
END;
SELECT dbo.gettotalmanufacturingcost('A2118150102', 2018) AS Totalmanufacturingcost;

--8. Design a stored procedure to insert new records into the 
--sales table and use a trigger to enforce constraints on the 
--quantity sold, ensuring it doesn't exceed the available 
--inventory.

select * from fact_sales_monthly 
CREATE TABLE fact_sales_log (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    [date] DATE,
    product_code VARCHAR(20),
    customer_code INT,
    sold_quantity INT
);
DROP TRIGGER New_log_sales;



CREATE PROCEDURE Insertnewsalesrecord
@sold_quantity int,
    @product_code Varchar(20),
    @customer_code INT,
    @date date
AS
BEGIN
    insert into fact_sales_monthly([date],product_code,customer_code,sold_quantity) 
    Values(@date, @product_code,@customer_code,@sold_quantity)
    
END;


EXEC Insertnewsalesrecord
    @sold_quantity = 75, 
    @product_code = 'A2118150103', 
    @customer_code = 70022085, 
    @date = '2017-09-01';
EXEC sp_helptext 'Insertnewsalesrecord';

EXEC Insertnewsalesrecord
    @sold_quantity = 10,
    @product_code = 'A2118150103',
    @customer_code = 70022085,
    @date = '2017-09-01';
Alter PROCEDURE Insertnewsalesrecord
@sold_quantity int,
    @product_code Varchar(20),
    @customer_code INT,
    @date date
AS
BEGIN
    insert into fact_sales_monthly([date],product_code,customer_code,sold_quantity) 
    Values(@date, @product_code,@customer_code,@sold_quantity)
    
END;
EXEC Insertnewsalesrecord
    @sold_quantity = 10,
    @product_code = 'A2118150103',
    @customer_code = 70022085,
    @date = '2017-09-01';
sp_help fact_sales_monthly;
select * from fact_sales_monthly where
    
    product_code = 'A2118150103'And
    customer_code = 70022085 And
    [date] = '2017-09-01';



--9. Apply the LEAD or LAG function to compare monthly 
--sales quantities of a product with the previous month's sales.
Select * from fact_sales_monthly
select
month([date]) as Month,
sold_quantity,
lag (sold_quantity,1,0)over (Partition by product_code order by [date]) as Prev_Month_sales,
lead(sold_quantity,1,0)over (Partition by product_code order by [date]) as Next_Month_sales
from fact_sales_monthly

--10. Create a query to identify the top-selling products in 
--each market based on their total sales quantity, utilizing 
--subqueries and window functions.

WITH TopSellingProduct AS (
    SELECT 
        s.product_code,
        SUM(s.sold_quantity) AS total_sold,
        c.market
    FROM fact_sales_monthly s
    join dim_customer c 
    on s.customer_code = c.customer_code
    GROUP BY s.product_code,c.market
)
SELECT *
FROM (
    SELECT 
        ms.product_code,
        
        ms.total_sold,
        ms.market,
        RANK() OVER (Partition by ms.market ORDER BY total_sold DESC) AS rank_in_market
    FROM TopSellingProduct ms
) ranked
where rank_in_market = 1
;
--11. Develop a user-defined function to calculate the total 
--freight cost for a product based on its market and fiscal 
--year. Then, integrate this function into a stored procedure to 
--update the overall cost.
select * from fact_freight_cost
CREATE FUNCTION gettotalfreightcost (
    @market varchar(40),
    @fiscal_year INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total_freight_cost INT;

    SELECT @total_freight_cost = ISNULL(SUM(freight_pct), 0)
    FROM fact_freight_cost
    WHERE market = @market
      AND fiscal_year = @fiscal_year;

    RETURN @total_freight_cost;
END;
SELECT dbo.gettotalfreightcost('India', 2018) AS TotalFreightCost;


---12. Write a trigger that automatically updates the 
--inventory count in the product table whenever a new sale is 
--recorded, utilizing inbuilt functions to perform the 
--calculation.
select* from dim_product
CREATE TABLE fact_inventory_monthly (
    product_code VARCHAR(45),
    date DATE,
    available_quantity INT,
    PRIMARY KEY (product_code, date),
    FOREIGN KEY (product_code) REFERENCES fact_sales_monthly(product_code)
);

drop  table fact_inventory_monthly 
CREATE TABLE fact_inventory_monthly (
    product_code VARCHAR(45),
    date DATE,
    available_quantity INT,
    
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);
-- Sample inventory data
INSERT INTO fact_inventory_monthly (product_code, date, available_quantity)
VALUES
('A2118150101', '2017-09-01', 500),   -- Mouse
('A2118150101', '2017-09-01', 300),   -- Keyboard
('A2118150102', '2017-09-01', 200),   -- Laptop
('A2118150103', '2017-09-01', 150),   -- Monitor
('A2118150101', '2017-09-01', 400),   -- Headphones
('A2118150102', '2017-09-01', 250), -- Tablet 
('A2118150103', '2017-09-01', 600), -- External Hard Drive 
('A2118150104', '2017-09-01', 350), -- Printer 
('A2118150105', '2017-09-01', 275), -- Router 
('A2118150101', '2017-09-01', 180), -- Smartwatch 
('A2118150103', '2017-09-01', 420);

Select * from fact_inventory_monthly
select * from dim_product
select * from fact_sales_monthly
-- Trigger to update inventory after a new sale
-- Trigger to update inventory after a new sale
CREATE TRIGGER trg_update_inventory
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    -- Deduct sold quantity from inventory fact table
    UPDATE inv
    SET inv.available_quantity = inv.available_quantity - i.sold_quantity
    FROM fact_inventory_monthly inv
    INNER JOIN inserted i
        ON inv.product_code = i.product_code
       AND inv.date = i.date;  -- ensure same product and period
END;

INSERT INTO fact_sales_monthly (product_code, date, sold_quantity)
VALUES ('A2118150101', '2017-09-01', 50);

select * from fact_sales_monthly

--13. Implement a trigger to enforce referential integrity, 
--ensuring that only products listed in the product table can be 
--added to the sales table, utilizing subqueries to validate the 
--data.
select* from dim_product
select * from fact_sales_monthly

create trigger refrential_integrity
on fact_sales_monthly
after insert,update
as
begin
     
     if exists (
     select 1 from
     inserted i
     left join dim_product p
     on i.product_code = p.product_code 
     where p.product_code is null
     )
begin
     Raiserror('Invalid product_code,Referential integrity violation.', 16, 1)
     ROLLBACK TRANSACTION
     Return
end
END

INSERT INTO fact_sales_monthly ([date], product_code, customer_code, sold_quantity)
VALUES ('2017-09-01', 'A2118150103', 70022085, 10);


--14. Design a stored procedure to generate a report showing 
--the month-over-month growth rate of sales for each 
--product, using window functions to calculate the percentage 
--change.
select * from fact_sales_monthly
CREATE procedure getmonthgrowthrateofsales(
                 @month  date,
                 @sold_quantity int)
as
begin
    select month([Date]) as month_over_month_sales ,
           sold_quantity = @sold_quantity 
           from fact_sales_monthly
End

Exec getmonthgrowthrateofsales 

CREATE PROCEDURE getMonthGrowthRateSales
AS
BEGIN
    ;WITH MonthlySales AS (
        SELECT 
            product_code,
            MONTH([date]) AS sales_month,
            YEAR([date]) AS sales_year,
            SUM(sold_quantity) AS total_sold
        FROM fact_sales_monthly
        GROUP BY product_code, YEAR([date]), MONTH([date])
    )
    SELECT 
        product_code,
        sales_year,
        sales_month,
        total_sold,
        LAG(total_sold) OVER (PARTITION BY product_code ORDER BY sales_year, sales_month) AS prev_month_sold,
        CASE 
            WHEN LAG(total_sold) OVER (PARTITION BY product_code ORDER BY sales_year, sales_month) = 0 
                 OR LAG(total_sold) OVER (PARTITION BY product_code ORDER BY sales_year, sales_month) IS NULL
            THEN NULL
            ELSE ROUND(
                (CAST(total_sold AS FLOAT) - LAG(total_sold) OVER (PARTITION BY product_code ORDER BY sales_year, sales_month)) 
                / LAG(total_sold) OVER (PARTITION BY product_code ORDER BY sales_year, sales_month) * 100, 2
            )
        END AS growth_rate_percent
    FROM MonthlySales
    ORDER BY product_code, sales_year, sales_month;
END;
GO
EXEC getMonthGrowthRateSales;

---15. Develop a user-defined function to calculate the 
--average discount percentage given to customers for a 
--specific product, utilizing inbuilt functions to aggregate and 
--analyze the data.
select * from dim_product
select * from fact_gross_price
select * from fact_pre_invoice_deductions
select * from fact_post_invoice_deductions

create function avergediscountpercentage(
@product_code varchar(45)
)
Returns int
as
begin
    Declare @Avg_discount_percentage int
    select @Avg_discount_percentage = AVG( ((ISNULL(pre.pre_invoice_discount_pct,0) + ISNULL(post.discounts_pct,0)) * 100.0) / gp.gross_price )
    from dim_product p join fact_gross_price gp on p.product_code = gp.product_code
    
    join fact_post_invoice_deductions post on post.product_code = gp.product_code
     join fact_pre_invoice_deductions pre on pre.customer_code = post.customer_code
    where p.product_code = @product_code 
          
Return @Avg_discount_percentage
End

SELECT dbo.avergeDiscountPercentage('A2118150101') AS Avg_discount_percentage;

--16. Write a query to identify the customers who made the 
--highest total purchases in each region, using subqueries and 
--window functions to perform the analysis.
WITH customer_totals AS ( SELECT c.customer_code, c.region, SUM(s.sold_quantity) AS total_purchases FROM fact_sales_monthly s 
INNER JOIN dim_customer c ON s.customer_code = c.customer_code 
GROUP BY c.customer_code, c.region ), ranked_customers AS ( SELECT customer_code, region, total_purchases, 
ROW_NUMBER() OVER (PARTITION BY region ORDER BY total_purchases DESC) AS rn FROM customer_totals ) 
SELECT customer_code, region, total_purchases FROM ranked_customers WHERE rn = 1;

--17. Create a stored procedure to calculate the total revenue 
--generated from sales for a given period, using inbuilt 
--functions to handle date manipulation and aggregation.
select * from fact_sales_monthly
select * from dim_product
select * from fact_gross_price
select * from fact_pre_invoice_deductions
select * from fact_post_invoice_deductions

CREATE PROCEDURE sp_calculate_revenue
    @start_date DATE,
    @end_date DATE
AS
BEGIN
    SELECT 
        SUM((s.sold_quantity * gp.gross_price) 
            - (pre.pre_invoice_discount_pct + post.discounts_pct)) AS total_revenue
    FROM fact_sales_monthly s
    INNER JOIN fact_gross_price gp
        ON s.product_code = gp.product_code
       
    INNER JOIN fact_pre_invoice_deductions pre
        ON s.customer_code = pre.customer_code
       
    INNER JOIN fact_post_invoice_deductions post
        ON s.customer_code = post.customer_code
       
    WHERE s.date BETWEEN @start_date AND @end_date;
END;

Exec sp_calculate_revenue '2017-09-01' ,'2017-09-01' 

--18. Implement a trigger to automatically update the 
--forecasted quantity in the forecast table whenever a new 
--product is added to the product table, utilizing a userdefined function to calculate the forecast.
CREATE FUNCTION dbo.fn_initial_forecast(@product_code VARCHAR(45))
RETURNS INT
AS
BEGIN
    -- Example logic: default forecast of 100 units
    RETURN 100;
END;

CREATE TRIGGER trg_update_forecast_quantity
ON dim_product
AFTER INSERT
AS
BEGIN
    INSERT INTO fact_forecast_monthly (date, fiscal_year, product_code, customer_code, forecast_quantity)
    SELECT 
        GETDATE() AS date,
        YEAR(GETDATE()) AS fiscal_year,
        i.product_code,
        'DEFAULT_CUST' AS customer_code,   -- placeholder, adjust as needed
        dbo.fn_initial_forecast(i.product_code) AS forecast_quantity
    FROM inserted i;
END;
ALTER TABLE fact_forecast_monthly DROP CONSTRAINT FK__fact_fore__custo__4CA06362;
ALTER TABLE fact_forecast_monthly
ALTER COLUMN customer_code VARCHAR(50);


INSERT INTO dim_product (product_code, division, segment, category, product, variant)
VALUES ('A0118150108', 'P & A', 'Accessories', 'Mouse', 'AQ MB Lito', 'Premium');
select * from dim_product
select * from fact_forecast_monthly

--19. Develop a trigger to identify outliers in the monthly 
--sales data and flag them for further investigation, leveraging 
--window functions to detect deviations from the expected 
--sales patterns.
-- Outlier log table
CREATE TABLE sales_outliers (
    product_code VARCHAR(45),
    date DATE,
    customer_code INT,
    sold_quantity INT,
    deviation_flag VARCHAR(20),
    logged_at DATETIME DEFAULT GETDATE()
);

-- Trigger to detect outliers
CREATE TRIGGER trg_flag_sales_outliers
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    ;WITH sales_stats AS (
        SELECT 
            product_code,
            AVG(sold_quantity * 1.0) OVER (PARTITION BY product_code) AS avg_qty,
            STDEV(sold_quantity * 1.0) OVER (PARTITION BY product_code) AS std_qty,
            sold_quantity,
            date,
            customer_code
        FROM fact_sales_monthly
    )
    INSERT INTO sales_outliers (product_code, date, customer_code, sold_quantity, deviation_flag)
    SELECT 
        i.product_code,
        i.date,
        i.customer_code,
        i.sold_quantity,
        'OUTLIER'
    FROM inserted i
    INNER JOIN sales_stats s
        ON i.product_code = s.product_code
       AND i.date = s.date
       AND i.customer_code = s.customer_code
    WHERE ABS(i.sold_quantity - s.avg_qty) > (2 * s.std_qty);  -- threshold
END;

---20. Write a query to retrieve the products with the highest 
--average gross price across all fiscal years, using subqueries
--and inbuilt functions to perform the analysis
-- Subquery to calculate average gross price per product
WITH avg_prices AS (
    SELECT 
        gp.product_code,
        AVG(gp.gross_price) AS avg_gross_price
    FROM fact_gross_price gp
    GROUP BY gp.product_code
)
-- Main query to select products with the highest average
SELECT 
    p.product_code,
    p.product,
    ap.avg_gross_price
FROM avg_prices ap
INNER JOIN dim_product p
    ON ap.product_code = p.product_code
WHERE ap.avg_gross_price = (
    SELECT MAX(avg_gross_price) FROM avg_prices
);


---Task 6---
---Write a SQL query that calculates the forecast accuracy for a given product over different fiscal years.
SELECT 
    f.product_code,
    f.fiscal_year,
    ROUND(
        100 * (1 - AVG(ABS(s.sold_quantity - f.forecast_quantity) * 1.0 / NULLIF(s.sold_quantity,0))),
        2
    ) AS forecast_accuracy_percentage
FROM fact_forecast_monthly f inner join fact_sales_monthly s on f.product_code = s.product_code
Where f.product_code = 'A2118150104'
GROUP BY f.product_code, f.fiscal_year
ORDER BY fiscal_year;
----
--Utilize Pivot table functionality to present the forecast quantity 
--and actual sold quantity side by side for each month within a fiscal year.

SELECT 
    fiscal_year,
    product_code,
    
    SUM(CASE WHEN qty_type = 'Forecast' THEN quantity ELSE 0 END) AS forecast_quantity,
    SUM(CASE WHEN qty_type = 'Sold'   THEN quantity ELSE 0 END) AS actual_quantity
FROM (
    SELECT 
        product_code,
        fiscal_year,
        month(date) as month,
        'Forecast' AS qty_type,
        forecast_quantity AS quantity
    FROM fact_forecast_monthly
    WHERE product_code = 'A2118150104'

    UNION ALL

    SELECT 
        product_code,
        YEAR(date),
        month(date) as month,
        'Sold' AS qty_type,
        sold_quantity AS quantity
    FROM fact_sales_monthly
    WHERE product_code = 'A2118150104'
) As combined
GROUP BY fiscal_year,month,product_code
ORDER BY fiscal_year,month;


---Calculate forecast accuracy as the percentage of actual sold quantity compared to forecast quantity.
SELECT 
    f.product_code,
    f.fiscal_year,
    
    ROUND(
        100 *(sum(s.sold_quantity)* 1.0/nullif( sum(f.forecast_quantity),0)),
        2
    ) AS forecast_accuracy_percentage
FROM fact_forecast_monthly f inner join fact_sales_monthly s on f.product_code = s.product_code

GROUP BY f.product_code, f.fiscal_year
ORDER BY fiscal_year;

---Interpret the results to identify months with high or low forecast accuracy and provide possible reasons for the discrepancies.
SELECT 
    f.fiscal_year,
    f.product_code,
    MONTH(s.date) AS Month,
    ROUND(
        100 * (SUM(s.sold_quantity) * 1.0 / NULLIF(SUM(f.forecast_quantity), 0)),
        2
    ) AS forecast_accuracy_percentage
FROM fact_forecast_monthly f
INNER JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
   
GROUP BY f.fiscal_year, f.product_code, MONTH(s.date)
ORDER BY forecast_accuracy_percentage DESC;




