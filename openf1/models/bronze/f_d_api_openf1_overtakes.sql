with source as (
        select {{ iceberg_safe_columns(source('pg', 'overtakes')) }} from {{ source('pg', 'overtakes') }}
  ),
  renamed as (
      select
          {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("overtaking_driver_number") }},
        {{ adapter.quote("overtaken_driver_number") }},
        {{ adapter.quote("date") }},
        {{ adapter.quote("position") }},
        {{ adapter.quote("ingestion_time") }},
        {{ adapter.quote("hash_key") }}

      from source
  )
  select * from renamed
    