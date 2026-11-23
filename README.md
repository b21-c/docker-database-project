# Product Expiration Tracker Database

IS202 Group 5 Deliverable 3

## Tables
- users: employees and managers who log in
- category: product categories & how many days before expiration to warn
- product: products with quantity, shelf location, and expiration date
- expiration_alert: alerts for products that are about to expire
- discarded_product: log of thrown-out products and why

## Start the database
Open Docker Desktop, then run:

docker compose up -d

## Connect to the database
docker exec -it expiration_tracker_db psql -U admin -d expiration_tracker

Host: localhost
Port: 5432
Database: expiration_tracker
User: group5
Password: tracker2026

## Stop the database
docker compose down

To stop and delete all data (the SQL scripts run again on the next start):

docker compose down -v