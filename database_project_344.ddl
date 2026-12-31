/*
This creates the tables for the restaurant's database as detailed in the diagram.

chef					(chef_id, full_name, specialty, employment_start_date, email,
							phone_number)
dish					(dish_name, cuisine, meal_type)
ingredient				(ingredient_name, calories_per_100g, cholesterol_per_100g,
							sodium_per_100g, protein_per_100g, carbohydrates_per_100g,
                        	has_peanuts, has_eggs, mass_g_per_cup)
supplier				(supplier_name, location, safety_rating)
dining_event			(event_id, event_name, event_description, host_name, event_date,
							time_slot)
event_attendee			(event_id, attendee_id, full_name, email, phone_number, seat,
							dietary_restriction)
deliver_batch			(batch_id, address, email, phone_number, event_date, time_slot)
driver					(driver_id, full_name, employment_start_date, email,
							phone_number)

cooks					(chef_id, dish_name)
features				(dish_name, ingredient_name, ingredient_quantity_cup)
supplies				(supplier_name, ingredient_name, price_dollars_per_g)
served_at				(dish_name, event_id, requested_quantity)
deliver_batch_part		(batch_ID, dish_name, driver_id, num_orders_for_dish, batch_date)
*/


create table chef (
  chef_id				varchar(8),
  full_name				varchar(100) not null,
  specialty				varchar(20),
  employment_start_date	date not null,
  email					varchar(50),
  phone_number			varchar(10),
  constraint chef_contactable check (email is not null or phone_number is not null),
  primary key (chef_id)
);

create table dish (
  dish_name				varchar(50),
  cuisine				varchar(20),
  meal_type				varchar(10),
  primary key (dish_name)
);

create table ingredient (
  ingredient_name		varchar(50),
  calories_per_100g		numeric(7,3) check (calories_per_100g >= 0),
  cholesterol_per_100g	numeric(7,3) check (cholesterol_per_100g >= 0),
  sodium_per_100g		numeric(7,3) check (sodium_per_100g >= 0),
  protein_per_100g		numeric(7,3) check (protein_per_100g >= 0),
  carbohydrates_per_100g		numeric(7,3) check (carbohydrates_per_100g >= 0),
  has_peanuts			boolean,
  has_eggs				boolean,
  mass_g_per_cup		numeric(7,3) check (mass_g_per_cup > 0),
  primary key (ingredient_name)
);

create table supplier (
  supplier_name			varchar(50),
  location				varchar(100) not null,
  safety_rating			numeric(2,1) check (safety_rating >= 0),
  primary key (supplier_name)
);

create table dining_event (
  event_id				varchar(8),
  event_name			varchar(100) not null,
  event_description		varchar(255) not null,
  host_name				varchar(100) not null,
  event_date			date not null,
  day					varchar(1) not null,
  start_time			time not null,
  end_time				time not null,
  primary key (event_id)
);

create table event_attendee (
  event_id				varchar(8),
  attendee_id			varchar(8),
  full_name				varchar(100),
  email					varchar(50),
  phone_number			varchar(10),
  seat					varchar(10),
  dietary_restriction	varchar(20),
  constraint attendee_contactable check (email is not null or phone_number is not null),
  primary key (event_id, attendee_id),
  foreign key (event_id)
  	references dining_event (event_id)
  	on delete cascade
);

create table deliver_batch (
  batch_id				varchar(8),
  address				varchar(100) not null,
  email					varchar(50),
  phone_number			varchar(10),
  event_date			date not null,
  day					varchar(1) not null,
  start_time			time not null,
  end_time				time not null,
  constraint delivery_contactable check (email is not null or phone_number is not null),
  primary key (batch_id)
);

create table driver (
  driver_id				varchar(8),
  full_name				varchar(100) not null,
  specialty				varchar(20),
  employment_start_date	date not null,
  email					varchar(50),
  phone_number			varchar(10),
  constraint driver_contactable check (email is not null or phone_number is not null),
  primary key (driver_id)
);




create table cooks (
  chef_id				varchar(8),
  dish_name				varchar(50),
  primary key (chef_id, dish_name),
  foreign key (chef_id)
  	references chef (chef_id)
  	on delete cascade,
  foreign key (dish_name)
  	references dish (dish_name)
  	on delete restrict
);

create table features (
  dish_name				varchar(50),
  ingredient_name		varchar(50),
  ingredient_quantity_cup	numeric(6,3) not null check (ingredient_quantity_cup > 0),
  primary key (dish_name, ingredient_name),
  foreign key (dish_name)
  	references dish (dish_name)
  	on delete cascade,
  foreign key (ingredient_name)
  	references ingredient (ingredient_name)
  	on delete restrict
);

create table supplies (
  supplier_name			varchar(50),
  ingredient_name		varchar(50),
  price_dollars_per_g	numeric(7,3) not null check (price_dollars_per_g >= 0),
  primary key (supplier_name, ingredient_name),
  foreign key (supplier_name)
  	references supplier (supplier_name)
  	on delete cascade,
  foreign key (ingredient_name)
  	references ingredient (ingredient_name)
  	on delete restrict
);

create table served_at (
  dish_name			varchar(50),
  event_id			varchar(8),
  requested_quantity	numeric(3),
  primary key (dish_name, event_id),
  foreign key (dish_name)
  	references dish (dish_name)
  	on delete cascade,
  foreign key (event_id)
  	references dining_event (event_id)
  	on delete cascade
);

create table deliver_batch_part (
  batch_id			varchar(8),
  dish_name			varchar(50),
  driver_id			varchar(8),
  num_orders_for_dish	numeric(3),
  batch_date		date not null,
  primary key (batch_id, dish_name, driver_id),
  foreign key (batch_id)
  	references deliver_batch (batch_id)
  	on delete restrict,
  foreign key (dish_name)
  	references dish (dish_name)
  	on delete restrict,
  foreign key (driver_id)
  	references driver (driver_id)
  	on delete restrict
);




create or replace function verify_supplied()
	returns trigger as $$
	begin
	if (select count(*) from supplies where supplies.ingredient_name = new.ingredient_name) <= 0 then
		raise exception 'transaction failed: ingredient % must be in supplies table alongside its supplier.', new.ingredient_name;
	end if;
	return new;
end;
$$ language plpgsql;

create constraint trigger verify_supplied
after insert or update on ingredient
deferrable initially deferred
for each row
execute function verify_supplied();



create or replace function verify_suppliable()
	returns trigger as $$
	begin
	if (select count(*) from supplies where supplies.supplier_name = new.supplier_name) <= 0 then
		raise exception 'transaction failed: supplier % must be in supplies table alongside an ingredient.', new.supplier_name;
	end if;
	return new;
end;
$$ language plpgsql;

create constraint trigger verify_suppliable
after insert or update on supplier
deferrable initially deferred
for each row
execute function verify_suppliable();



create or replace function verify_featurable()
	returns trigger as $$
	begin
	if (select count(*) from features where features.dish_name = new.dish_name) <= 0 then
		raise exception 'transaction failed: dish % must be in features table alongside an ingredient.', new.dish_name;
	end if;
	return new;
end;
$$ language plpgsql;

create constraint trigger verify_featurable
after insert or update on dish
deferrable initially deferred
for each row
execute function verify_featurable();



create or replace function verify_actually_cooks()
	returns trigger as $$
	begin
	if (select count(*) from cooks where cooks.chef_id = new.chef_id) <= 0 then
		raise exception 'transaction failed: chef % must be in cooks table alongside a dish that they can cook.', new.chef_id;
	end if;
	return new;
end;
$$ language plpgsql;

create constraint trigger verify_actually_cooks
after insert or update on chef
deferrable initially deferred
for each row
execute function verify_actually_cooks();



create or replace function verify_deliver_batch_has_parts()
	returns trigger as $$
	begin
	if (select count(*) from deliver_batch_part where deliver_batch_part.batch_id = new.batch_id) <= 0 then
		raise exception 'transaction failed: deliver_batch % must have at least one part.', new.batch_id;
	end if;
	return new;
end;
$$ language plpgsql;

create constraint trigger verify_deliver_batch_has_parts
after insert or update on deliver_batch
deferrable initially deferred
for each row
execute function verify_deliver_batch_has_parts();
