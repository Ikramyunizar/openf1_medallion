with source as (
        select {{ iceberg_safe_columns(source('pg', 'intervals')) }} from {{ source('pg', 'intervals') }}
  ),
  renamed as (
      select
          {{ adapter.quote("date") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("interval") }},
        {{ adapter.quote("driver_number") }},
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("gap_to_leader") }},
        {{ adapter.quote("ingestion_time") }},
        {{ adapter.quote("hash_key") }}

      from source
  )
  select * from renamed
    