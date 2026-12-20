with source as (
        select {{ iceberg_safe_columns(source('pg', 'starting_grid')) }} from {{ source('pg', 'starting_grid') }}
  ),
  renamed as (
      select
          {{ adapter.quote("position") }},
        {{ adapter.quote("driver_number") }},
        {{ adapter.quote("lap_duration") }},
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("ingestion_time") }}

      from source
  )
  select * from renamed
    