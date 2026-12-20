with source as (
        select {{ iceberg_safe_columns(source('pg', 'stints')) }} from {{ source('pg', 'stints') }}
  ),
  renamed as (
      select
          {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("stint_number") }},
        {{ adapter.quote("driver_number") }},
        {{ adapter.quote("lap_start") }},
        {{ adapter.quote("lap_end") }},
        {{ adapter.quote("compound") }},
        {{ adapter.quote("tyre_age_at_start") }},
        {{ adapter.quote("ingestion_time") }}

      from source
  )
  select * from renamed
    