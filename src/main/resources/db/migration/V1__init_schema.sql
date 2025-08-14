CREATE TABLE team (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL UNIQUE,
    team_color CHAR(7) NOT NULL,
    team_points SMALLINT DEFAULT 0
);

CREATE TABLE driver (
    driver_id SERIAL PRIMARY KEY,
    driver_number SMALLINT NOT NULL,
    driver_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    driver_points SMALLINT DEFAULT 0,
    broadcast_name CHAR(3) NOT NULL,
    driver_color CHAR(7) NOT NULL
);

CREATE TABLE driver_team_assignment (
    driver_team_assignment_id SERIAL PRIMARY KEY,
    driver_id INT NOT NULL,
    team_id INT NOT NULL,
    session_id INT NOT NULL,
    car_number SMALLINT NOT NULL
);

CREATE TABLE event_round (
    round_id SERIAL PRIMARY KEY,
    season_year SMALLINT NOT NULL,
    round_number SMALLINT NOT NULL,
    country VARCHAR(50),
    event_location VARCHAR(50),
    official_event_name VARCHAR(255),
    event_name VARCHAR(150),
    event_date DATE,
    event_format BOOLEAN
);

CREATE TABLE session_ (
    session_id SERIAL PRIMARY KEY,
    round_id INT NOT NULL,
    session_name VARCHAR(25) NOT NULL,
    session_date TIMESTAMP NOT NULL
);

CREATE TABLE compound (
    compound_id SERIAL PRIMARY KEY,
    compound_hardness SMALLINT,
    compound_name VARCHAR(20)
);

CREATE TABLE lap (
    lap_id SERIAL PRIMARY KEY,
    session_id INT NOT NULL,
    driver_team_assignment_id INT NOT NULL,
    laptime_ms INT NOT NULL,
    lap_number SMALLINT,
    pit_int_time INT,
    pit_out_time INT,
    stint SMALLINT,
    sector_1_time INT,
    sector_2_time INT,
    sector_3_time INT,
    sector_1_session_time INT,
    sector_2_session_time INT,
    sector_3_session_time INT,
    is_personal_best BOOLEAN,
    compound_id INT,
    speed_i1 SMALLINT,
    speed_i2 SMALLINT,
    speed_fl SMALLINT,
    speed_st SMALLINT,
    tyre_life SMALLINT,
    lap_start_time INT,
    lap_start_date TIMESTAMP,
    position SMALLINT,
    track_status SMALLINT
);

CREATE TABLE car_data (
    car_data_id SERIAL PRIMARY KEY,
    lap_id INT NOT NULL,
    driver_team_assignment_id INT NOT NULL,
    date_ DATE NOT NULL,
    time_ TIME NOT NULL,
    rpm SMALLINT,
    speed SMALLINT,
    n_gear SMALLINT,
    throttle SMALLINT,
    brake BOOLEAN,
    drs BOOLEAN,
    session_time TIMESTAMP,
    track_status SMALLINT,
    distance INT,
    differencial_distance float,
    relative_distance INT,
    driver_ahead INT,
    distance_driver_ahead INT
);

CREATE TABLE pos_data (
    pos_data_id SERIAL PRIMARY KEY,
    lap_id INT NOT NULL,
    driver_team_assignment_id INT NOT NULL,
    date_ DATE NOT NULL,
    time_ INT NOT NULL,
    car_status BOOLEAN,
    x SMALLINT,
    y SMALLINT,
    z SMALLINT,
    session_time TIMESTAMP,
    track_status SMALLINT,
    distance INT,
    differencial_distance float,
    relative_distance INT,
    driver_ahead INT,
    distance_driver_ahead INT
);

CREATE TABLE weather (
    session_id SERIAL PRIMARY KEY,
    time_ INT NOT NULL,
    air_temp SMALLINT,
    humidity SMALLINT,
    pressure SMALLINT,
    rainfall BOOLEAN,
    track_temp SMALLINT,
    wind_direction SMALLINT,
    wind_speed SMALLINT
);

ALTER TABLE car_data
ADD CONSTRAINT fk_car_data_lap
FOREIGN KEY (lap_id) REFERENCES lap(lap_id),
ADD CONSTRAINT fk_car_data_driver_team_assignment
FOREIGN KEY (driver_team_assignment_id) REFERENCES driver_team_assignment(driver_team_assignment_id);

ALTER TABLE pos_data
ADD CONSTRAINT fk_car_pos_data
FOREIGN KEY (lap_id) REFERENCES lap(lap_id),
ADD CONSTRAINT fk_pos_data_driver_team_assignment
FOREIGN KEY (driver_team_assignment_id) REFERENCES driver_team_assignment(driver_team_assignment_id);

ALTER TABLE lap
ADD CONSTRAINT fk_lap_compound
FOREIGN KEY (compound_id) REFERENCES compound(compound_id),
ADD CONSTRAINT fk_lap_session
FOREIGN KEY (session_id) REFERENCES session_;

ALTER TABLE driver_team_assignment
ADD CONSTRAINT fk_driver_team_assignment_driver
FOREIGN KEY (driver_id) REFERENCES driver(driver_id),
ADD CONSTRAINT fk_driver_team_assignment_team
FOREIGN KEY (team_id) REFERENCES team(team_id),
ADD CONSTRAINT fk_driver_team_assignment_session
FOREIGN KEY (session_id) REFERENCES session_(session_id);

ALTER TABLE session_
ADD CONSTRAINT fk_session_event_round
FOREIGN KEY (round_id) REFERENCES event_round(round_id);

ALTER TABLE weather
ADD CONSTRAINT fk_weather_session
FOREIGN KEY (session_id) REFERENCES session_(session_id);
