with source as (
        select {{ iceberg_safe_columns(source('pg', 'session_result')) }} from {{ source('pg', 'session_result') }}
  ),
  renamed as (
      select
          {{ adapter.quote("position") }},
        {{ adapter.quote("driver_number") }},
        {{ adapter.quote("number_of_laps") }},
        {{ adapter.quote("points") }},
        {{ adapter.quote("dnf") }},
        {{ adapter.quote("dns") }},
        {{ adapter.quote("dsq") }},
        {{ adapter.quote("duration") }},
        {{ adapter.quote("gap_to_leader") }},
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("ingestion_time") }},
        {{ adapter.quote("hash_key") }}

      from source
  )
  select * from renamed
    