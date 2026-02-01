-- Автобусное предприятие общественного транспорта

-- Модели автобусов
CREATE TABLE bus_models (
  model_id        SERIAL PRIMARY KEY,
  model_name      VARCHAR(100) NOT NULL,
  manufacturer    VARCHAR(100) NOT NULL,
  capacity        INTEGER NOT NULL CHECK (capacity > 0),
  fuel_type       VARCHAR(20) NOT NULL
);

-- Автобусы
CREATE TABLE buses (
  bus_id              SERIAL PRIMARY KEY,
  model_id            INTEGER NOT NULL REFERENCES bus_models(model_id),
  license_plate       VARCHAR(15) NOT NULL UNIQUE,
  year_manufactured   INTEGER NOT NULL,
  status              VARCHAR(20) NOT NULL DEFAULT 'active'
                        CHECK (status IN ('active', 'maintenance', 'decommissioned'))
);

-- Водители
CREATE TABLE drivers (
  driver_id       SERIAL PRIMARY KEY,
  full_name       VARCHAR(150) NOT NULL,
  license_number  VARCHAR(20) NOT NULL UNIQUE,
  license_expiry  DATE NOT NULL,
  phone           VARCHAR(20),
  hire_date       DATE NOT NULL
);

-- Остановки
CREATE TABLE stops (
  stop_id     SERIAL PRIMARY KEY,
  stop_name   VARCHAR(150) NOT NULL,
  latitude    DECIMAL(9,6),
  longitude   DECIMAL(9,6),
  address     VARCHAR(255)
);

-- Маршруты
CREATE TABLE routes (
  route_id        SERIAL PRIMARY KEY,
  route_number    VARCHAR(10) NOT NULL UNIQUE,
  route_name      VARCHAR(200) NOT NULL,
  route_type      VARCHAR(20) NOT NULL DEFAULT 'regular'
                    CHECK (route_type IN ('regular', 'express', 'night'))
);

-- Остановки на маршруте
CREATE TABLE route_stops (
  route_id            INTEGER NOT NULL REFERENCES routes(route_id),
  stop_id             INTEGER NOT NULL REFERENCES stops(stop_id),
  stop_order          INTEGER NOT NULL CHECK (stop_order > 0),
  distance_from_start DECIMAL(6,2),
  PRIMARY KEY (route_id, stop_id),
  UNIQUE (route_id, stop_order)
);

-- Расписание
CREATE TABLE schedules (
  schedule_id     SERIAL PRIMARY KEY,
  route_id        INTEGER NOT NULL REFERENCES routes(route_id),
  departure_time  TIME NOT NULL,
  day_type        VARCHAR(20) NOT NULL DEFAULT 'weekday'
                    CHECK (day_type IN ('weekday', 'weekend', 'holiday'))
);

-- Рейсы
CREATE TABLE trips (
  trip_id         SERIAL PRIMARY KEY,
  schedule_id     INTEGER NOT NULL REFERENCES schedules(schedule_id),
  bus_id          INTEGER NOT NULL REFERENCES buses(bus_id),
  driver_id       INTEGER NOT NULL REFERENCES drivers(driver_id),
  trip_date       DATE NOT NULL,
  status          VARCHAR(20) NOT NULL DEFAULT 'planned'
                    CHECK (status IN ('planned', 'in_progress', 'completed', 'cancelled'))
);

-- Прохождение остановок
CREATE TABLE trip_stops (
  trip_id             INTEGER NOT NULL REFERENCES trips(trip_id),
  stop_id             INTEGER NOT NULL REFERENCES stops(stop_id),
  planned_arrival     TIME,
  actual_arrival      TIME,
  passengers_boarded  INTEGER DEFAULT 0,
  passengers_exited   INTEGER DEFAULT 0,
  PRIMARY KEY (trip_id, stop_id)
);
