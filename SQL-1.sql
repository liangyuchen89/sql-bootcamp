select * from us_companies
Limit 10;

select sector, industry from industries
LIMIT 10;

select distinct sector from industries;

SELECT ticker, company_name from us_companies
ORDER BY ticker desc, company_name ASC;

SELECT count(ticker),count(distinct ticker) From us_companies;

SELECT ticker, fiscal_year,fiscal_period,eps from us_fundamental_ttm
ORDER BY eps DESC
LIMIT 10;

SELECT max(pe_ttm),min(pe_ttm) FROM us_derived_ratios_daily
LIMIT 10;

SELECT*from market_index
where index_name='SPX' and index_date='2022-08-31'
order by weight desc;

SELECT sum(weight) from market_index
where index_name='SPX' and index_date=(
    select max(index_date) from market_index
    where index_name='SPX'
)
and ticker in ('AAPL','MSFT''GOOG','AMZN','TSLA');

SELECT * from us_shareprices_daily
where ticker='AAPL' and price_date between '2021-01-01' and '2021-12-31';

SELECT ticker, fiscal_year, fiscal_period, eps
 from us_fundamental_ttm
 where eps IS NOT NULL
 order BY eps ASC
 limit 1;

select ticker, fiscal_year, fiscal_period, eps
from us_fundamental_ttm
where publish_date<='2020-12-31' and ticker!='BRK-A'
order by eps DESC
limit 1;


select index_name, index_date, count(distinct ticker) from market_index
group by index_name, index_date;


select ticker, max(eps) from us_fundamental_ttm
group by ticker
order by max(eps) desc
limit 5;

SELECT* from(
    select industry_id, count(ticker) as ticker_count
    from us_companies
    group by industry_id
) as tbl_grp
order by ticker_count desc;