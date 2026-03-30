create table users(
	user_id serial primary key,
	username varchar(50) not null unique,
	email varchar(100) not null unique,
	rating decimal(3, 2) default 0.0
);

create table categories(
	category_id serial primary key,
	name_ varchar(100) not null unique
);

create type lot_status as enum ('Active', 'Finished', 'Cancelled');

create table lots(
	lot_id serial primary key,
	seller_id int not null references users(user_id),
	category_id int not null references categories(category_id),
	title varchar(150) not null,
	description text,
	start_price decimal(15, 2) not null,
	end_time timestamp not null,
	status lot_status default 'Active'
);

create table bids(
	bid_id serial primary key,
	lot_id int not null references lots(lot_id),
	bidder_id int not null references users(user_id),
	bid_amount decimal(15, 2) not null,
	bid_time timestamp default current_timestamp
);

create table transactions(
	transaction_id serial primary key,
	lot_id int not null unique references lots(lot_id),
	buyer_id int not null references users(user_id),
	final_amount decimal(15, 2) not null,
	transaction_date timestamp default current_timestamp
);