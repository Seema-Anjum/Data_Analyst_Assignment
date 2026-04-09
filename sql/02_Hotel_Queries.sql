
-- Q1: Last booked room 
SELECT  user_id, room_no
FROM bookings
ORDER BY booking_date DESC
LIMIT 1;

-- Q2: Billing in November 2021
SELECT 
    bookings.booking_id,
    SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill_amount
FROM bookings 
JOIN booking_commercials ON bookings.booking_id = booking_commercials.booking_id
JOIN items ON booking_commercials.item_id = items.item_id
WHERE strftime('%Y-%m', bookings.booking_date) = '2021-11'
GROUP BY bookings.booking_id;


-- Q3: Bills greater than 1000
SELECT 
    booking_commercials.bill_id,
    SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill_amount
FROM bookings 
JOIN booking_commercials ON bookings.booking_id = booking_commercials.booking_id
JOIN items ON booking_commercials.item_id = items.item_id
WHERE strftime('%Y-%m', bookings.booking_date) = '2021-10'
GROUP BY booking_commercials.bill_id, bookings.booking_id
HAVING total_bill_amount > 1000;



--Q4: Most/Least Ordered Item per Month 
SELECT 
    month,
    MAX(total_qty) AS max_ordered_qty,
    MIN(total_qty) AS min_ordered_qty
FROM (
    
    SELECT 
        strftime('%m', bill_date) AS month, 
        item_id, 
        SUM(item_quantity) AS total_qty
    FROM booking_commercials
    WHERE strftime('%Y', bill_date) = '2021'
    GROUP BY month, item_id
)
GROUP BY month;



-- Q5: 2nd Highest Bill
 SELECT 
     bookings.booking_id,
    SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill
    FROM bookings
    JOIN booking_commercials ON bookings.booking_id = booking_commercials.booking_id
    JOIN items ON booking_commercials.item_id = items.item_id
    GROUP BY bookings.booking_id
    ORDER BY total_bill DESC 
    limit 1
    offset 1;