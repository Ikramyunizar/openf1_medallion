with distincted as ( 
select distinct circuit_key,circuit_short_name,circuit_type,country_code,country_name,country_flag from {{ ref('openf1', 'dim_api_openf1_meetings') }}
)

select * from distincted
