select c.name_, count(l.lot_id) as total_lots
from categories c
left join lots l on c.category_id = l.category_id
group by c.name_;

select avg(start_price) as average_start_price
from lots l
join categories c on l.category_id = c.category_id
where c.name_ = 'автомобілі 1970-х';

select u.username, count(l.lot_id) as lots_count
from users u
join lots l on u.user_id = l.seller_id
group by u.username
order by lots_count desc
limit 1;

select l.title, sum(b.bid_amount) as total_bids_sum
from lots l
join bids b on l.lot_id = b.lot_id
group by l.title
order by total_bids_sum desc;