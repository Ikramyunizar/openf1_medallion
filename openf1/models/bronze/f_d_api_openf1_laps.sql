with source as (
        select {{ iceberg_safe_columns(source('pg', 'laps')) }} from {{ source('pg', 'laps') }}
  ),
  renamed as (
      select
          {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        cast({{ adapter.quote("driver_number") }}as integer) as driver_number ,
        {{ adapter.quote("lap_number") }},
        {{ adapter.quote("date_start") }},
        {{ adapter.quote("duration_sector_1") }},
        {{ adapter.quote("duration_sector_2") }},
        {{ adapter.quote("duration_sector_3") }},
        {{ adapter.quote("i1_speed") }},
        {{ adapter.quote("i2_speed") }},
        {{ adapter.quote("is_pit_out_lap") }},
        {{ adapter.quote("lap_duration") }},
        {{ adapter.quote("st_speed") }},
        {{ adapter.quote("ingestion_time") }},
        {{ adapter.quote("hash_key") }}

      from source
  )
  select * from renamed
    