select b.user_id,b.room_no
from bookings b
join(
    select user_id,max(booking_date)as last_booking 
    from bookings
    group by user_id)
lb on b.user_id=lb.user_id and b.booking_date=lb.last_booking;


select bc.booking_id, 
  sum(bc.item_quantity*i.item_rate)as total_amount
from booking_commercials bc
join items i on bc.item_id=i.item_id
where month(bc.bill_date)=11 and year(bc.bill_date)=2021
group by bc.booking_id;



select bc.bill_id,
sum(bc.item_quuantity*i.item_rate)as bill_amount
from booking_commercials bc
join items i on bc.item_id=i.item_id
where month(bc.bill_date)=10 and year(bc.bill_date)=2021
group by bc.bill_id
having sum(bc.item_quantity*i.item_rate)>1000;


select month(bill_date) as month,item_id,sum(item_quantity) as total_qty
from booking_commercials
where year(bill_date)=2021
group by month(bill_date),item_id
order by month,total_qty desc;


select * from (select month(bc.bill_date) as month,b.user_id,
  sum(bc.item_quantity*i.item_rate) as total_bill
from booking_commercials bc
join bookings b on bc.booking_id=b.booking_id
join items i on bc.item_id=i.item_id
where year(bc.bill_date)=2021
group by month(bc.bill_date),b.user_id
order by total_bill desc 
LIMIT 2
)t
order by total_bill asc
LIMIT 1;