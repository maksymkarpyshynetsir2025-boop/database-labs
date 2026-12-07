USE parking_db;


SELECT *
FROM parkings;


SELECT 
    COUNT(ticket_id) AS total_tickets
FROM tickets;


SELECT 
    parking_id,
    COUNT(space_id) AS spaces_count
FROM parking_spaces
GROUP BY parking_id
HAVING spaces_count > 2;


SELECT 
    c.client_id,
    c.full_name AS client_name,
    car.license_plate
FROM clients c
JOIN cars car ON c.client_id = car.client_id;


SELECT 
    ps.session_id,
    ps.car_id,
    ps.entry_time
FROM parking_sessions ps
WHERE ps.entry_time >= NOW() - INTERVAL 30 DAY;