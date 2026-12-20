with source as (
        select {{ iceberg_safe_columns(source('pg', 'weather')) }} from {{ source('pg', 'weather') }}
  ),
  renamed as (
      select
          {{ adapter.quote("date") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("wind_direction") }},
        {{ adapter.quote("air_temperature") }},
        {{ adapter.quote("humidity") }},
        {{ adapter.quote("pressure") }},
        {{ adapter.quote("rainfall") }},
        {{ adapter.quote("wind_speed") }},
        {{ adapter.quote("track_temperature") }},
        {{ adapter.quote("ingestion_time") }}

      from source
  )
  select * from renamed
    