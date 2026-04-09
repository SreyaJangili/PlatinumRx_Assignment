select sales_channel,
 sum(amount) as revenue
from clinic_sales
where year(datetime)=2021
group by sales_channel;


select uid,sum(amount) as total_spent
from clinic_sales
where year(datetime)=2021
group by uid
order by total_spent desc
limit 10;


select m.month,m.revenue,e.expense,(m.revenue-e.expense) as profit,
case when(m.revenue-e.expense)>0 then'Profitable'
     else 'Not Profitable'
END as status
from(select month(datetime) as month,sum(amount) as revenue
from clinic_sales
where year(datetime)=2021
group by month)m
join(select month (datetime) as month, sum(amount) as expense
from expenses
where year(datetime)=2021
group by month)e
on m.month=e.month;


select c.city,cs.cid,
 sum(cs.amount)-IFNULL(sum(e.amount),0) as profit
from clinics c
join clinic_sales cs on c.cid=cs.cid
left join expenses e on c.cid=e.cid
where month(cs.datetime)=1 and year(cs.datetime)=2021
group by c.city,cs.cid
order by c.city,profit desc;


select c.state,cs.cid,
sum(cs.amount)-coalesce(sum(e.amount),0) as profit
from clinics c
left join expenses e on c.cid=e.cid
join clinic_sales cs on c.cid=cs.cid
where month(cs.datetime)=1
and year(cs.datetime)=2021
group by c.state,cs.cid
having count(*)>=1;


