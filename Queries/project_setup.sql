CREATE DATABASE IF NOT EXISTS CALIFORNIA_DB;
create schema california_db.bronze;

CREATE FILE FORMAT IF NOT EXISTS PUBLIC.FF_CSV
    TYPE = 'CSV'
    SKIP_HEADER = 1

create table california_db.bronze.cali_houses as
(SELECT 
     $1 :: float as longitude
    ,$2 :: float as latitude
    ,$3 :: number as housing_median_age
    ,$4 :: number as total_rooms
    ,$5 :: number as total_bedrooms
    ,$6 :: number as population
    ,$7 :: number as households
    ,$8 :: float as median_income
    ,$9 :: number as median_house_value
    ,$10 :: text as ocean_proximity

FROM @CALIFORNIA_DATA_STAGE/housing.csv
(file_format => FF_CSV)
);
    
    