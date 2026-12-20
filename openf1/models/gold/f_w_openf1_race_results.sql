select
	sss.session_key,
	sss.circuit_short_name ,
	sss.meeting_key,
	sss.session_name,
	sss."year",
	sss.date_start,
	sss.date_end, 
	rslt.driver_number,
	rslt.points,
	drv.full_name,
	case 
		when rslt."position" = 'RT' then null
		else  cast(rslt."position" as integer) 
	end as post,
	rslt."position"
from
    {{ ref('dim_api_openf1_sessions') }} sss
inner join {{ ref('f_d_api_openf1_session_results') }} rslt  on
	rslt.session_key = sss.session_key
    
inner join {{ ref('f_d_api_openf1_drivers') }} drv  on
	drv.driver_number = rslt.driver_number
	and rslt.session_key = drv.session_key
	--where "position" = 'RT'

 where session_type = 'Race'
 order by
 	sss.date_start desc,
	sss.session_key,
case 
		when rslt."position" = 'RT' then null
		else  cast(rslt."position" as integer) 
	end 