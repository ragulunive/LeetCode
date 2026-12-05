# Write your MySQL query statement below
SELECT request_at  as "Day",round(count(case when status <> 'completed' then 1 end)/count(status),2) AS "Cancellation Rate" FROM 
Trips join Users U1 on client_id = U1.users_id
join Users U2 on driver_id = U2.users_id 
where U1.banned <> 'Yes' and U2.banned <> 'Yes' and request_at between "2013-10-01" and "2013-10-03"  group by request_at