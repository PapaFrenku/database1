SELECT 
	r.route_no,
	r.departure_airport,
	r.arrival_airport,
	ad.airport_name->>'ru' as departure_airport_name,
	f.actual_arrival
FROM routes AS r
JOIN 
    bookings.flights f ON f.route_no = r.route_no
JOIN bookings.airports_data ad 
    ON ad.airport_code = r.departure_airport
WHERE 
    f.status = 'Arrived'
ORDER BY 
    f.actual_arrival DESC
LIMIT 20;