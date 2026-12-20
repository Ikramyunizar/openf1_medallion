with source as (
        select {{ iceberg_safe_columns(source('pg', 'pits')) }} from {{ source('pg', 'pits') }}
  ),
  renamed as (
      select     
        *
      from source
  )
  select * from renamed
    