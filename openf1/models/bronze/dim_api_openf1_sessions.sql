with source as (
        select {{ iceberg_safe_columns(source('pg', 'sessions')) }} from {{ source('pg', 'sessions') }}
  ),
  renamed as (
      select
          {{ adapter.quote("session_key") }},
        {{ adapter.quote("session_type") }},
        {{ adapter.quote("session_name") }},
        {{ adapter.quote("date_start") }},
        {{ adapter.quote("date_end") }},
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("circuit_key") }},
        {{ adapter.quote("circuit_short_name") }},
        {{ adapter.quote("country_key") }},
        {{ adapter.quote("country_code") }},
        {{ adapter.quote("country_name") }},
        {{ adapter.quote("location") }},
        {{ adapter.quote("year") }},
        {{ adapter.quote("is_cancelled") }},
        {{ adapter.quote("ingestion_time") }}

      from source
  )
  select * from renamed
    