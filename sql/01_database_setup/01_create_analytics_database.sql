/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 01_create_analytics_database.sql
PURPOSE  : Create a separate database for analytical development
SOURCE   : olist_ecommerce
TARGET   : olist_analytics
DBMS     : MySQL 8.0
===============================================================================
*/

-- Create a dedicated database for analytical objects.
-- The original source database remains unchanged.

CREATE DATABASE IF NOT EXISTS olist_analytics
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

-- Set the analytical database as the active database.
USE olist_analytics;

-- Confirm the active database.
SELECT DATABASE() AS active_database;
