create table flights (
	flight_id serial primary key,
	flight_name varchar(100),
	available_seats INT
);
create table booking (
	booking_id serial primary key,
	flight_id int references flights(flight_id),
	customer_name varchar(100)

);

insert into flights (flight_name, available_seats)
Values ('VN123', 3),('VN456',2);

Begin;
update flights
set available_seats = available_seats - 1
where flight_name = 'VN123';

insert into booking (flight_id,customer_name)
values(1,'Nguyen Van A');

commit;


BEGIN;
UPDATE flights 
SET available_seats = available_seats - 1 
WHERE flight_name = 'VN123';
INSERT INTO booking (flight_id, customer_name) 
VALUES (99, 'Nguyen Van B'); 
ROLLBACK;

SELECT * FROM flights;
SELECT * FROM booking;