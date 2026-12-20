with dim_person_drivers as  (
select  distinct full_name,broadcast_name, name_acronym,to_hex(xxhash64(to_utf8(concat_ws(cast(driver_number as varchar),full_name)))) as person_id  from {{ ref('f_d_api_openf1_drivers') }} 
)
select * from dim_person_drivers