INSERT INTO users (username, password_hash, full_name, role) VALUES
  ('rbitange', 'hashed_pw_1', 'Ron Bitange', 'manager'),
  ('hsalman', 'hashed_pw_2', 'Huma Salman', 'employee'),
  ('bchoi', 'hashed_pw_3', 'Brandon Choi', 'employee'),
  ('ddaniel', 'hashed_pw_4', 'David Daniel', 'employee'),
  ('smanjunath', 'hashed_pw_5', 'Samarth Manjunath', 'manager');

INSERT INTO category (category_name, warning_days) VALUES
  ('Dairy', 3),
  ('Bakery', 2),
  ('Snacks', 7);

INSERT INTO product (product_name, category_id, quantity, shelf_location, expiration_date, unit_cost, added_by, date_added) VALUES
  ('Whole Milk 1 Gal', 1, 24, 'Aisle 1 - Fridge A', '2026-11-13', 3.49, 2, '2026-11-06 08:00:00'),
  ('Soy Milk', 1, 10, 'Aisle 1 - Fridge B', '2026-11-20', 2.99, 4, '2026-11-06 08:10:00'),
  ('Chocolate Cake', 2, 4, 'Bakery Case', '2026-11-12', 15.00, 3, '2026-11-08 07:30:00'),
  ('Croissants', 2, 12, 'Bakery Case', '2026-11-11', 1.50, 3, '2026-11-09 07:30:00'),
  ('Chocolate Bar', 3, 40, 'Front Register', '2026-12-15', 1.25, 2, '2026-11-01 09:00:00');

INSERT INTO expiration_alert (product_id, alert_date, is_checked, checked_by) VALUES
  (1, '2026-11-10', TRUE, 2),
  (3, '2026-11-10', FALSE, NULL),
  (4, '2026-11-09', FALSE, NULL);

INSERT INTO discarded_product (product_id, quantity, reason, discarded_by, discard_date) VALUES
  (4, 3, 'Expired', 3, '2026-11-09'),
  (1, 2, 'Damaged carton', 4, '2026-11-08');
  
  