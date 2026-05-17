-- Users table to store user information
CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Devices table to store device details linked to users
CREATE TABLE Devices (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    type VARCHAR(50),
    status VARCHAR(20),
    user_id INTEGER REFERENCES Users(id)
);

-- Rooms table to organize devices by rooms
CREATE TABLE Rooms (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    user_id INTEGER REFERENCES Users(id)
);

-- Schedules table for scheduled device actions
CREATE TABLE Schedules (
    id SERIAL PRIMARY KEY,
    device_id INTEGER REFERENCES Devices(id),
    schedule_time TIMESTAMP,
    action VARCHAR(50)
);

-- AutomationRules table for user-defined automation rules
CREATE TABLE AutomationRules (
    id SERIAL PRIMARY KEY,
    rule_name VARCHAR(50),
    condition TEXT,
    action TEXT,
    user_id INTEGER REFERENCES Users(id)
);