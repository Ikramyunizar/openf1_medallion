with source as (
    select {{ iceberg_safe_columns(source('pg', 'drivers')) }}
    from {{ source('pg', 'drivers') }}
),
renamed as (
    select
        {{ adapter.quote("meeting_key") }},
        {{ adapter.quote("session_key") }},
        {{ adapter.quote("driver_number") }},
        {{ adapter.quote("broadcast_name") }},
        {{ adapter.quote("full_name") }},
        {{ adapter.quote("name_acronym") }},
        {{ adapter.quote("team_name") }},
        {{ adapter.quote("team_colour") }},
        {{ adapter.quote("first_name") }},
        {{ adapter.quote("last_name") }},
        {{ adapter.quote("headshot_url") }},
        {{ adapter.quote("country_code") }},
        {{ adapter.quote("ingestion_time") }},
        {{ adapter.quote("hash_key") }}
    from source
)
select * from renamed