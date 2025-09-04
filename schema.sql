CREATE TABLE daily_ridership(trip_date DATE, total_trips BIGINT, avg_duration_sec DOUBLE, unique_start_stations BIGINT, unique_end_stations BIGINT, member_trips HUGEINT, casual_trips HUGEINT, avg_start_lat DOUBLE, avg_start_lng DOUBLE);;
CREATE TABLE hourly_patterns(hour_of_day BIGINT, day_of_week BIGINT, trip_count BIGINT, avg_duration DOUBLE, member_casual VARCHAR, percentage DOUBLE);;
CREATE TABLE station_popularity(station_id VARCHAR, station_name VARCHAR, lat DOUBLE, lng DOUBLE, start_count BIGINT, end_count BIGINT, total_activity BIGINT);;
CREATE TABLE trips_unified(ride_id VARCHAR, rideable_type VARCHAR, started_at TIMESTAMP, ended_at TIMESTAMP, start_station_name VARCHAR, start_station_id VARCHAR, end_station_name VARCHAR, end_station_id VARCHAR, start_lat DOUBLE, start_lng DOUBLE, end_lat DOUBLE, end_lng DOUBLE, member_casual VARCHAR, trip_duration INTEGER, bike_id VARCHAR, birth_year INTEGER, gender INTEGER, source_file VARCHAR, source_format VARCHAR, processed_at TIMESTAMP);;

CREATE OR REPLACE TABLE trips_agg_time AS
SELECT 
    DATE_TRUNC('day', started_at) AS trip_day,
    COUNT(*) AS total_trips,
    COUNT(*) FILTER (WHERE member_casual = 'member') AS member_trips,
    COUNT(*) FILTER (WHERE member_casual = 'casual') AS casual_trips,
    AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY 1;

CREATE OR REPLACE TABLE station_activity AS
SELECT 
    start_station_id,
    start_station_name,
    COUNT(*) AS trips_started,
    COUNT(*) FILTER (WHERE end_station_id IS NOT NULL) AS trips_ended
FROM trips
GROUP BY 1, 2;

CREATE OR REPLACE TABLE station_trends AS
SELECT 
    DATE_TRUNC('month', started_at) AS month,
    start_station_id,
    start_station_name,
    COUNT(*) AS trips
FROM trips
GROUP BY 1,2,3;

CREATE OR REPLACE TABLE station_geo AS
SELECT 
    start_station_id,
    start_station_name,
    start_lat,
    start_lng,
    COUNT(*) AS total_trips
FROM trips
GROUP BY 1,2,3,4;


CREATE OR REPLACE TABLE user_demographics AS
SELECT
    (YEAR(CURRENT_DATE) - birth_year) AS age,
    gender,
    member_casual,
    COUNT(*) AS total_users
FROM trips
WHERE birth_year IS NOT NULL
GROUP BY 1,2,3;


CREATE OR REPLACE TABLE trips_agg_week AS
SELECT 
    DATE_TRUNC('week', started_at) AS trip_week,
    COUNT(*) AS total_trips,
    COUNT(*) FILTER (WHERE member_casual = 'member') AS member_trips,
    COUNT(*) FILTER (WHERE member_casual = 'casual') AS casual_trips,
    AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY 1
ORDER BY 1;


CREATE OR REPLACE TABLE trips_agg_month AS
SELECT 
    DATE_TRUNC('month', started_at) AS trip_month,
    COUNT(*) AS total_trips,
    COUNT(*) FILTER (WHERE member_casual = 'member') AS member_trips,
    COUNT(*) FILTER (WHERE member_casual = 'casual') AS casual_trips,
    AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY 1
ORDER BY 1;


CREATE OR REPLACE TABLE trips_avg_duration_user AS
SELECT
    member_casual,
    AVG(trip_duration) AS avg_duration
FROM trips
GROUP BY member_casual;
