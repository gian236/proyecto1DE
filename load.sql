COPY daily_ridership FROM 'exported_data/daily_ridership.parquet' (FORMAT 'parquet');
COPY hourly_patterns FROM 'exported_data/hourly_patterns.parquet' (FORMAT 'parquet');
COPY station_popularity FROM 'exported_data/station_popularity.parquet' (FORMAT 'parquet');
COPY trips_unified FROM 'exported_data/trips_unified.parquet' (FORMAT 'parquet');
