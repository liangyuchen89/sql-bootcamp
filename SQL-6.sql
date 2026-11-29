with current_tbl as(
    select ticker, fiscal_year, revenue from(
        select*,
        rank() over(partition by ticker order by fiscal_year desc)as idx
        from us_fundamental_annual
        where ticker in(
            select ticker from market_index where index_name='SPX'
        )
)as tbl
where idx=1
),

prev_tbl as(
    select ticker, fiscal_year, revenue from(
        select*,
        rank() over(partition by ticker order by fiscal_year desc)as idx
        from us_fundamental_annual
        where ticker in(
            select ticker from market_index where index_name='SPX'
        )
)as tbl
where idx=5
)

select current_tbl.ticker,
prev_tbl.fiscal_year,current_tbl.fiscal_year,
prev_tbl.revenue/1000000,current_tbl.revenue/1000000,
(power(current_tbl.revenue/prev_tbl.revenue, 1/5)-1)*100 as cagar
from current_tbl
left join prev_tbl on current_tbl.ticker=prev_tbl.ticker
order by cagar desc;