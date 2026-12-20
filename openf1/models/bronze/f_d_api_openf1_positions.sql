with source as (
        select {{ iceberg_safe_columns(source('pg', 'positions')) }} from {{ source('pg', 'positions') }}
  ),
  renamed as (
      select
          *
      from source
  )
  select * from renamed
    