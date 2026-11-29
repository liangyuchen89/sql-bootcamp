with px_today as(
    select ticker, adj_close from us_shareprices_daily
    where price_date='2022-09-08' and ticker in(
        select ticker from market_index where index_name='SPX'
    )
),
px_yesterday as(
    select ticker, adj_close from us_shareprices_daily
    where price_date='2022-09-07' and ticker in(
        select ticker from market_index where index_name='SPX'
    )
)


select px_today.ticker,(px_today.adj_close/ px_yesterday.adj_close-1)*100 as perf
from px_today
left join px_yesterday on px_today.ticker=px_yesterday.ticker
order by perf desc
limit 10;


