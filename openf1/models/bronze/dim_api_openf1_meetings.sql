with source as (
        select {{ iceberg_safe_columns(source('pg', 'meetings')) }} from {{ source('pg', 'meetings') }}
  )
  select * from source
    