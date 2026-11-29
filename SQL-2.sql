select as_of_date, sum(weight) from equity_index_constituents
group by as_of_date
order by sum(weight) desc;

select figi,count(*) from equity_index_constituents
where as_of_date='2026-04-07'
group by figi
order by count(*) desc;

select* from equity_index_constituents
where as_of_date='2026-04-07' and figi='BBGF8H68BQXS';

select* from( 
    select as_of_date, count(figi) as c, count(distinct figi) as c_
    from equity_index_constituents
    group by as_of_date
) as ta
where ta.c!=ta.c_;

select figi, count(*) from equity_index_constituents
where as_of_date='2026-03-25'
group by figi
order by count(*) desc;

select* from equity_index_constituents
where as_of_date='2026-03-24' and ticker='GXM'--figi='BBGBW8BKFPF9';

select '2026-01-01' as  as_of_date,figi,ticker,currency, weight,0.0 as daily_return,
0.0 as mtd_return, market_cap_loc,market_cap_usd
from equity_index_constituents
where as_of_date=(
    select max(as_of_date) from equity_index_constituents
    where as_of_date<='2026-01-01'
);


select as_of_date, count(*)
from equity_index_constituents
group by as_of_date
order by count(*);


select*from equity_index_constituents
where as_of_date='2025-06-18';

select as_of_date, count(currency) from equity_index_constituents
group by as_of_date
order by count(currency);

select distinct currency from equity_index_constituents;
select currency, avg(market_cap_loc/market_cap_usd) from equity_index_constituents
group by currency;

select 
as_of_date, 
std(daily_return)/lag(std(daily_return)) over(order by as_of_date) as ratio
from equity_index_constituents
group by as_of_date
order by ratio desc;

select as_of_date, ticker,daily_return from equity_index_constituents
where as_of_date>='2026-06-28' and ticker='GUDI';


