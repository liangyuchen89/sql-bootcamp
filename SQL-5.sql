select pe.ratio_date, indu.sector, avg(pe.pe_ttm) from(
    select ticker, ratio_date,
    case
        when pe_ttm>100 then null
        when pe_ttm>=0 then pe_ttm
        else null
    end as pe_ttm
    from us_derived_ratios_daily
    where ticker in(select ticker from market_index where index_name='SPX')
    and ratio_date>='2020-12-31'
)as pe
left join us_companies as comp on pe.ticker=comp.ticker
left join industries as indu on comp.industry_id=indu.industry_id
group by indu.sector, pe.ratio_date
order by pe.ratio_date, indu.sector