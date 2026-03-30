insert into users(username, email, rating) values
('user_1', 'user_1@gmail.com', 4.78),
('user_2', 'user_2@gmail.com', 4.16);

insert into categories(name_) values
('автомобілі 1970-х');

-- додам третій insert (лоти для роботи з наступними запитами)
insert into lots(seller_id, category_id, title, start_price, end_time, status) values
(1, 1, 'Dodge Challenger', 1500000.00, '2026-03-24 10:31:17', 'Active'),
(2, 1, 'Porsche 911', 11500000.00, '2026-02-01 17:44:53', 'Active');

update users set rating = 4.95 where username = 'user_1';
update lots set start_price = 12000000.00 where title = 'Porsche 911';

delete from lots where seller_id = 1;
delete from lots where lot_id = 1324;

select * from lots
where category_id = 1 and status = 'Active';

select * from bids
where lot_id = 2
order by bid_amount desc;