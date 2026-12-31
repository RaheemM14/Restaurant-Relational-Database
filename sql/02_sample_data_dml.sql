
BEGIN;

INSERT INTO dish (dish_name, cuisine, meal_type) VALUES
('Spaghetti Carbonara', 'Italian', 'Entree'),
('Chicken Tikka Masala', 'Indian', 'Entree'),
('Chocolate Brownie', 'American', 'Dessert'),
('Sushi Roll', 'Japanese', 'Appetizer'),
('Tacos Al Pastor', 'Mexican', 'Entree'),
('Greek Salad', 'Greek', 'Entree'),
('Miso Soup', 'Japanese', 'Appetizer'),
('Apple Pie', 'American', 'Dessert');

INSERT INTO ingredient (ingredient_name, calories_per_100g, cholesterol_per_100g, sodium_per_100g, protein_per_100g, carbohydrates_per_100g, has_peanuts, has_eggs, mass_g_per_cup) VALUES
('Pasta', 157, 0, 1, 5.8, 30, false, false, 140),
('Eggs', 155, 373, 124, 13, 1.1, false, true, 243),
('Pancetta', 458, 85, 1400, 12, 0, false, false, 150),
('Chicken Breast', 165, 85, 74, 31, 0, false, false, 200),
('Heavy Cream', 345, 111, 34, 2.8, 2.7, false, false, 240),
('Cocoa Powder', 228, 0, 21, 20, 58, false, false, 100),
('Sushi Rice', 130, 0, 1, 2.4, 28, false, false, 185),
('Raw Tuna', 144, 38, 39, 23.3, 0, false, false, 150),
('Corn Tortilla', 218, 0, 45, 5, 45, false, false, 110),
('Pork Shoulder', 232, 86, 68, 18, 0, false, false, 225),
('Feta Cheese', 264, 89, 1116, 14, 4.1, false, false, 150),
('Cucumber', 15, 0, 2, 0.7, 3.6, false, false, 104),
('Miso Paste', 198, 0, 3722, 12, 25, false, false, 275),
('Tofu', 76, 0, 7, 8, 1.9, false, false, 252),
('Apples', 52, 0, 1, 0.3, 14, false, false, 125),
('Pie Crust', 437, 0, 410, 5.5, 46, false, true, 160);


INSERT INTO supplier (supplier_name, location, safety_rating) VALUES
('Global Foods Inc', '123 Logistics Way, New York, NY', 4.8),
('Fresh Dairy Farms', '456 Pasture Lane, Lancaster, PA', 4.5),
('Primal Meats', '789 Butcher Blvd, Chicago, IL', 4.2);

INSERT INTO chef (chef_id, full_name, specialty, employment_start_date, email, phone_number) VALUES
('CHF00001', 'Giovanni Rossi', 'Italian', '2023-01-15', 'g.rossi@restaurant.com', '5550192834'),
('CHF00002', 'Aanya Sharma', 'Indian', '2024-05-10', 'a.sharma@restaurant.com', '5550147281'),
('CHF00003', 'Marco Pierre', 'Pastry', '2025-11-01', 'm.pierre@restaurant.com', NULL);

INSERT INTO driver (driver_id, full_name, specialty, employment_start_date, email, phone_number) VALUES
('DRV00001', 'John Doe', 'Express Delivery', '2022-03-01', 'j.doe@delivery.com', '5550112233'),
('DRV00002', 'Jane Smith', 'Catering/Bulk', '2024-01-20', NULL, '5550199887');

INSERT INTO dining_event (event_id, event_name, event_description, host_name, event_date, day, start_time, end_time) VALUES
('EVT00001', 'Corporate Gala Dinner', 'Annual corporate celebration and awards ceremony.', 'Acme Corp', '2026-06-15', 'M', '18:00:00', '22:00:00'),
('EVT00002', 'Italian Food Festival', 'A celebration of traditional Italian cuisine and wine pairings.', 'Luigi Rossi', '2026-07-20', 'M', '17:00:00', '21:00:00');

INSERT INTO deliver_batch (batch_id, address, email, phone_number, event_date, day, start_time, end_time) VALUES
('BCH00001', '742 Evergreen Terrace, Springfield', 'homer@springfield.com', '5550164821', '2026-05-20', 'W', '12:00:00', '13:00:00'),
('BCH00002', '1600 Pennsylvania Ave, Washington DC', 'catering@dc.gov', NULL, '2026-06-01', 'M', '17:30:00', '19:30:00');




INSERT INTO cooks (chef_id, dish_name) VALUES
('CHF00001', 'Spaghetti Carbonara'),
('CHF00002', 'Chicken Tikka Masala'),
('CHF00003', 'Chocolate Brownie'),
('CHF00001', 'Greek Salad'),
('CHF00002', 'Sushi Roll'),
('CHF00002', 'Miso Soup'),
('CHF00002', 'Tacos Al Pastor'),
('CHF00003', 'Apple Pie');

INSERT INTO features (dish_name, ingredient_name, ingredient_quantity_cup) VALUES
('Spaghetti Carbonara', 'Pasta', 2),
('Spaghetti Carbonara', 'Eggs', 0.5),
('Spaghetti Carbonara', 'Pancetta', 0.75),
('Chicken Tikka Masala', 'Chicken Breast', 2.5),
('Chicken Tikka Masala', 'Heavy Cream', 1),
('Chocolate Brownie', 'Cocoa Powder', 1.25),
('Chocolate Brownie', 'Eggs', 0.75),
('Sushi Roll', 'Sushi Rice', 0.75),
('Sushi Roll', 'Raw Tuna', 0.5),
('Tacos Al Pastor', 'Corn Tortilla', 1),
('Tacos Al Pastor', 'Pork Shoulder', 1.25),
('Greek Salad', 'Feta Cheese', 0.5),
('Greek Salad', 'Cucumber', 1.5),
('Miso Soup', 'Miso Paste', 0.25),
('Miso Soup', 'Tofu', 0.5),
('Apple Pie', 'Apples', 3),
('Apple Pie', 'Pie Crust', 1.5);

INSERT INTO supplies (supplier_name, ingredient_name, price_dollars_per_g) VALUES
('Global Foods Inc', 'Pasta', 0.005),
('Fresh Dairy Farms', 'Eggs', 0.012),
('Primal Meats', 'Pancetta', 0.025),
('Primal Meats', 'Chicken Breast', 0.015),
('Fresh Dairy Farms', 'Heavy Cream', 0.008),
('Global Foods Inc', 'Cocoa Powder', 0.018),
('Global Foods Inc', 'Sushi Rice', 0.003),
('Global Foods Inc', 'Raw Tuna', 0.035),
('Global Foods Inc', 'Corn Tortilla', 0.004),
('Primal Meats', 'Pork Shoulder', 0.011),
('Fresh Dairy Farms', 'Feta Cheese', 0.016),
('Global Foods Inc', 'Cucumber', 0.002),
('Global Foods Inc', 'Miso Paste', 0.009),
('Fresh Dairy Farms', 'Tofu', 0.006),
('Global Foods Inc', 'Apples', 0.003),
('Fresh Dairy Farms', 'Pie Crust', 0.010);

INSERT INTO event_attendee (event_id, attendee_id, full_name, email, phone_number, seat, dietary_restriction) VALUES
('EVT00001', 'ATT00001', 'Alice Johnson', 'alice.j@example.com', '5550155667', 'Table 1A', NULL),
('EVT00001', 'ATT00002', 'Bob Smith', NULL, '5550188990', 'Table 1B', NULL),
('EVT00002', 'ATT00003', 'Charlie Brown', 'charlie@example.com', NULL, 'Seat 42', 'Nut Allergy');

INSERT INTO served_at (dish_name, event_id, requested_quantity) VALUES
('Spaghetti Carbonara', 'EVT00002', 45),
('Chicken Tikka Masala', 'EVT00001', 120),
('Chocolate Brownie', 'EVT00001', 115),
('Greek Salad', 'EVT00002', 30),
('Sushi Roll', 'EVT00001', 80),
('Miso Soup', 'EVT00001', 80);

INSERT INTO deliver_batch_part (batch_id, dish_name, driver_id, num_orders_for_dish, batch_date) VALUES
('BCH00001', 'Spaghetti Carbonara', 'DRV00001', 2, '2026-05-20'),
('BCH00002', 'Chicken Tikka Masala', 'DRV00002', 10, '2026-06-01'),
('BCH00002', 'Chocolate Brownie', 'DRV00002', 10, '2026-06-01'),
('BCH00001', 'Tacos Al Pastor', 'DRV00001', 4, '2026-05-20'),
('BCH00002', 'Apple Pie', 'DRV00002', 5, '2026-06-01');

COMMIT;
