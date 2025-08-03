create schema fly_emirates;
use fly_emirates;


-- Table: airports
create table airports (
	iata_code char(10) primary key,
    airport varchar(100),
    city varchar(100),
    state char(10),
    country char(10),
    latitude decimal(12,8),
    longitude decimal(12,8)
);
select * from airports;


-- Table: airlines
create table airlines (
	iata_code char(10),
    airline varchar(100) primary key
);
select * from airlines;


-- Table: flights
create table flights (
	year year,
    month int,
    day int,
    day_of_week int,
	airline varchar(100),
    flight_number int,
    tail_number varchar(20),
    origin_airport varchar(10),
    destination_airport varchar(10),
    scheduled_departure varchar(50),
    departure_time varchar(50),
    departure_delay int,
    taxi_out int,
    wheels_off varchar(10),
    scheduled_time int,
    elapsed_time int,
    air_time int,
    distance int,
    wheels_on varchar(10),
    taxi_in int,
    scheduled_arrival varchar(50),
    arrival_time varchar(50),
    arrival_delay int,
    diverted int,
    cancelled int,
    cancellation_reason char(10),
    air_system_delay int NULL,
    security_delay int,
    airline_delay int,
    late_aircraft_delay int,
    weather_delay int NULL);
select * from flights limit 10;
SELECT count(*) from flights;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cleaned_flights_final.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
-- list every column in order; use a user variable where the blank may appear:
(
    year,
    month,
    day,
    day_of_week,
	airline,
    flight_number,
    tail_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    departure_time,
    @departure_delay,
    @taxi_out,
    wheels_off,
    @scheduled_time,
    @elapsed_time,
    @air_time,
    distance,
    wheels_on,
    @taxi_in,
    scheduled_arrival,
    arrival_time,
    @arrival_delay,
    diverted,
    cancelled,
    cancellation_reason,
    @air_system_delay,   -- <- read into a variable first
    @security_delay,
    @airline_delay,
    @late_aircraft_delay,
    @weather_delay)

-- convert '' to NULL on the way in
SET
  air_system_delay     = NULLIF(TRIM(@air_system_delay), ''),
  security_delay       = NULLIF(TRIM(@security_delay), ''),
  airline_delay        = NULLIF(TRIM(@airline_delay), ''),
  late_aircraft_delay  = NULLIF(TRIM(@late_aircraft_delay), ''),
  weather_delay        = NULLIF(TRIM(@weather_delay), ''),
  departure_delay      = NULLIF(TRIM(@departure_delay), ''),
  taxi_out             = NULLIF(TRIM(@taxi_out), ''),
  elapsed_time         = NULLIF(TRIM(@elapsed_time), ''),
  air_time	           = NULLIF(TRIM(@air_time), ''),
  taxi_in	           = NULLIF(TRIM(@taxi_in), ''),
  arrival_delay        = NULLIF(TRIM(@arrival_delay), ''),
  scheduled_time       = NULLIF(TRIM(@scheduled_time), '');

-- Total Number of Flights:
SELECT COUNT(*) AS total_flights FROM flights;

--  Total Cancellations:
SELECT COUNT(*) AS cancelled_flights FROM flights WHERE cancelled = 1;

-- Cancellations by Reason:
SELECT 
  cancellation_reason,
  COUNT(*) AS total
FROM flights
WHERE cancelled = 1
GROUP BY cancellation_reason;
-- 'A' → Airline, 'B' → Weather, 'C' → National Airspace System (NAS), 'D' → Security

-- Diversions:
SELECT COUNT(*) AS diverted_flights FROM flights WHERE diverted = 1;
SELECT 
  ROUND(SUM(diverted) / COUNT(*), 2) AS diversion_rate
FROM flights where diverted=1;

-- Departure Delay Stats:
SELECT
  ROUND(AVG(departure_delay), 2) AS avg_departure_delay,
  ROUND(MIN(departure_delay), 2) AS min_departure_delay,
  ROUND(MAX(departure_delay), 2) AS max_departure_delay
FROM flights
WHERE departure_delay IS NOT NULL;

-- Arrival Delay Stats:
SELECT
  ROUND(AVG(arrival_delay), 2) AS avg_arrival_delay,
  ROUND(MIN(arrival_delay), 2) AS min_arrival_delay,
  ROUND(MAX(arrival_delay), 2) AS max_arrival_delay
FROM flights
WHERE arrival_delay IS NOT NULL;

-- Distribution of Delay Types:
SELECT
  ROUND(AVG(air_system_delay), 2) AS avg_air_system_delay,
  ROUND(AVG(security_delay), 2) AS avg_security_delay,
  ROUND(AVG(airline_delay), 2) AS avg_airline_delay,
  ROUND(AVG(late_aircraft_delay), 2) AS avg_late_aircraft_delay,
  ROUND(AVG(weather_delay), 2) AS avg_weather_delay
FROM flights;

-- contribution of different delay types (in minutes):
SELECT 'Air System' AS delay_type, SUM(air_system_delay) AS total_delay FROM flights
UNION
SELECT 'Security', SUM(security_delay) FROM flights
UNION
SELECT 'Airline', SUM(airline_delay) FROM flights
UNION
SELECT 'Late Aircraft', SUM(late_aircraft_delay) FROM flights
UNION
SELECT 'Weather', SUM(weather_delay) FROM flights;


-- On-Time Performance (OTP) Rate:  % of flights that arrive within 15 minutes of scheduled arrival time (i.e., arrival_delay <= 15)
SELECT 
  ROUND(SUM(CASE WHEN arrival_delay <= 15 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS otp_rate_percent
FROM flights
WHERE cancelled = 0;

-- Average Departure Delay:
SELECT ROUND(AVG(departure_delay), 2) AS avg_departure_delay FROM flights WHERE cancelled = 0;

-- Average Arrival Delay:
SELECT ROUND(AVG(arrival_delay), 2) AS avg_arrival_delay FROM flights WHERE cancelled = 0;

-- Cancellation Rate:
SELECT 
  ROUND(SUM(cancelled) / COUNT(*), 2) AS cancellation_rate
FROM flights;


-- Total Flights by Airline
SELECT airline, COUNT(*) AS total_flights
FROM flights
GROUP BY airline
ORDER BY total_flights DESC;

-- monthly flight trends:
SELECT month, COUNT(*) AS flights
FROM flights
GROUP BY month
ORDER BY month;

-- Average Delays by Airlines:
SELECT 
  airline,
  ROUND(AVG(arrival_delay), 2) AS avg_arr_delay,
  ROUND(AVG(departure_delay), 2) AS avg_dep_delay,
  ROUND(SUM(cancelled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
  ROUND(SUM(CASE WHEN arrival_delay <= 15 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS otp_rate
FROM flights
GROUP BY airline
ORDER BY otp_rate DESC;

-- Busiest airports:
SELECT origin_airport, COUNT(*) AS departures
FROM flights
GROUP BY origin_airport
ORDER BY departures DESC
LIMIT 10;

-- Average Delays by Origin airport:
SELECT 
  origin_airport,
  ROUND(AVG(arrival_delay), 2) AS avg_arr_delay,
  ROUND(AVG(departure_delay), 2) AS avg_dep_delay,
  COUNT(*) AS total_flights
FROM flights
GROUP BY origin_airport
ORDER BY avg_dep_delay DESC;

-- Average Delays by Destination airport:
SELECT 
  destination_airport,
  ROUND(AVG(arrival_delay), 2) AS avg_arr_delay,
  COUNT(*) AS total_flights
FROM flights
GROUP BY destination_airport
ORDER BY avg_arr_delay DESC;

-- Average Delays by Month:
SELECT 
  month,
  ROUND(AVG(arrival_delay), 2) AS avg_arr_delay,
  ROUND(AVG(departure_delay), 2) AS avg_dep_delay,
  ROUND(SUM(cancelled) * 100.0 / COUNT(*), 2) AS cancellation_rate
FROM flights
GROUP BY month
ORDER BY month;

-- Average Delays by Day of Week:
SELECT 
  day_of_week,
  ROUND(AVG(arrival_delay), 2) AS avg_arr_delay,
  ROUND(SUM(cancelled) * 100.0 / COUNT(*), 2) AS cancellation_rate
FROM flights
GROUP BY day_of_week
ORDER BY day_of_week;

-- Delays by Time of Day (based on scheduled_departure): 
SELECT
  CASE 
    WHEN scheduled_departure BETWEEN 0 AND 559 THEN 'Night'
    WHEN scheduled_departure BETWEEN 600 AND 1159 THEN 'Morning'
    WHEN scheduled_departure BETWEEN 1200 AND 1759 THEN 'Afternoon'
    ELSE 'Evening'
  END AS time_of_day,
  ROUND(AVG(arrival_delay), 2) AS avg_arrival_delay
FROM flights
GROUP BY time_of_day;
