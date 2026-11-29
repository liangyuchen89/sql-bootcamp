SELECT*from us_companies;

SELECT* from industries;

SELECT indu.sector, count(comp.ticker) as num_comp
from us_companies as comp
LEFT JOIN industries as indu
on comp.industry_id=indu.industry_id
group by indu.sector
order by num_comp DESC;

SELECT indu.sector, sum(mkt.weight) as wtg
from market_index as mkt
left join us_companies as comp
on comp.ticker=mkt.ticker
left join industries as indu
on indu.industry_id=comp.industry_id
where index_name='SPX'
group by indu.sector
order by wtg desc;

select sector, avg(roe) from(
    select* from(
        select*,
        rank() over(partition by ticker order by fiscal_year desc, fiscal_period desc) as per_rank
        from us_fundamental_ttm
    ) as ranked_ttm
    where per_rank=1 
) as ttm
left join us_companies as comp on ttm.ticker=comp.ticker
left join industries as indu on indu.industry_id=comp.industry_id 
group by sector;