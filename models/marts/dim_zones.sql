{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(location_id)'
) }}
 
Select
    location_id,
    borough,
    zone_name,
    service_zone,
    (service_zone = 'Airports' OR borough = 'EWR') AS je_letiste
From {{ ref('stg_taxi_zones') }}