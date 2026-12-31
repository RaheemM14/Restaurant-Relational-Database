-- Lists out all ingredients needed for each dish.
-- (which can be used to find a specific dish's ingredients)
SELECT 
    f.dish_name,
    f.ingredient_name,
    SUM(f.ingredient_quantity_cup) AS cups_for_each_ingredient
FROM features f
GROUP BY f.dish_name, f.ingredient_name
ORDER BY f.dish_name, cups_for_each_ingredient DESC;



-- Lists out the protein content of each dish.
-- (rounded to nearest 2 decimals)
SELECT 
    f.dish_name,
    COUNT(f.ingredient_name) AS unique_ingredients_count,
    ROUND(SUM((f.ingredient_quantity_cup * i.mass_g_per_cup * i.protein_per_100g) / 100), 2) AS total_protein_grams
FROM features f
	NATURAL JOIN ingredient i
GROUP BY f.dish_name
ORDER BY total_protein_grams DESC;



-- Lists out all the dishes that use an ingredient whose protein per 100g is above 10.
-- I decided to treat 10 as the cutoff for "primarily  a protein" since it's fairly high.
-- So, in other words, the point of this is to list dishes who use ingredients that are primarily proteins.
SELECT DISTINCT 
    f.dish_name,
    f.ingredient_name AS primary_protein_ingredient,
    i.protein_per_100g
FROM features f
    NATURAL JOIN ingredient i
WHERE i.protein_per_100g > 10
ORDER BY f.dish_name ASC;







-- Find all attendees with dietary restrictions at a specific event.
SELECT ea.full_name, ea.seat, ea.dietary_restriction
FROM event_attendee ea
	NATURAL JOIN dining_event de
WHERE de.event_name = 'Italian Food Festival' 
  AND ea.dietary_restriction IS NOT NULL;


-- Sums up all requested quantities of dishes, for each scheduled ON-SITE dining event (not deliveries in this query).
SELECT de.event_id, de.event_name, de.event_date, SUM(sa.requested_quantity) AS total_dishes_requested
FROM dining_event de
	NATURAL JOIN served_at sa
GROUP BY de.event_id, de.event_name, de.event_date
ORDER BY de.event_date ASC;



-- Sums up all requested quantities of dishes, for each scheduled ON-SITE dining event (not deliveries in this query).
SELECT de.event_id, de.event_name, de.event_date, SUM(sa.requested_quantity) AS total_dishes_requested
FROM dining_event de
	NATURAL JOIN served_at sa
GROUP BY de.event_id, de.event_name, de.event_date
ORDER BY de.event_date ASC;



-- Calculates the total calories and lists the allergens of each dish.
-- Also at the end, rounds to the 2nd decimal place
SELECT f.dish_name,
    ROUND(SUM((f.ingredient_quantity_cup * i.mass_g_per_cup * i.calories_per_100g) / 100), 2) AS total_calories,
    BOOL_OR(i.has_peanuts) AS contains_peanuts,
    BOOL_OR(i.has_eggs) AS contains_eggs
FROM features f
	NATURAL JOIN ingredient i
GROUP BY f.dish_name;



-- Calculates the cost to procure one dish, based on the price of its ingredients from suppliers.
SELECT f.dish_name,
    ROUND(SUM(f.ingredient_quantity_cup * i.mass_g_per_cup * s.price_dollars_per_g), 2) AS raw_material_cost_dollars
FROM features f
	NATURAL JOIN ingredient i
    NATURAL JOIN supplies s
GROUP BY f.dish_name
ORDER BY raw_material_cost_dollars DESC;



-- Identifies the safest supplier for an ingredient, based on the safety rating.
-- (fortunately, all the suppliers' safety ratings are quite high anyway!)
SELECT s.ingredient_name, s.supplier_name, sup.safety_rating, s.price_dollars_per_g
FROM supplies s
	NATURAL JOIN supplier sup
WHERE (s.ingredient_name, sup.safety_rating) IN (
    SELECT s2.ingredient_name, MAX(sup2.safety_rating)
    FROM supplies s2 NATURAL JOIN supplier sup2
    GROUP BY s2.ingredient_name
);


