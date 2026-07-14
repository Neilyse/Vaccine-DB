CREATE TABLE customer(
customerID SERIAL PRIMARY KEY,
first_name VARCHAR(200) NOT NULL,
last_name VARCHAR(200) NOT NULL,
gender VARCHAR(200) CHECK(gender IN ('Male','Female')),
Phone VARCHAR(200) NOT NULL UNIQUE,
email VARCHAR(200) NOT NULL UNIQUE,
address VARCHAR(200)
);


CREATE TABLE hotel_room(
roomID SERIAL PRIMARY KEY,
room_number INT NOT NULL UNIQUE,
room_type VARCHAR(200) NOT NULL,
capacity INT NOT NULL CHECK(capacity > 0),
price_per_night DECIMAL(10,2) NOT NULL CHECK (price_per_night > 0),
status VARCHAR(200) DEFAULT 'Availble'
					CHECK (status IN 
					('Availble', 'Occupied', 'Maintenance'))
);


CREATE TABLE hotel_booking (
hotel_bookingID SERIAL PRIMARY KEY,
customerID INT REFERENCES customer(customerID) NOT NULL,
roomID INT REFERENCES hotel_room(roomID) NOT NULL,
check_in_date DATE NOT NULL,
check_out_date DATE NOT NULL CHECK (check_out_date > check_in_date),
booking_date DATE DEFAULT CURRENT_DATE,
booking_status VARCHAR(200) DEFAULT 'Pendinng'
							CHECK (booking_status IN 
							('Pending', 'confirmed', 'Cancelled'))
);


CREATE TABLE event_hall (
hallID SERIAL PRIMARY KEY,
hall_name VARCHAR(200) NOT NULL UNIQUE,
capacity INT NOT NULL CHECK (capacity > 0),
location VARCHAR(200) NOT NULL,
rental_price DECIMAL(10,2) NOT NULL CHECK (rental_price >= 0),
status VARCHAR(200) DEFAULT 'Available'
					CHECK (status IN('Available', 'Booked', 'Maintenance'))
);


CREATE TABLE event_boking (
event_bookingID SERIAL PRIMARY KEY,
customerID INT REFERENCES customer(customerID) NOT NULL,
hallID INT REFERENCES event_hall(hallID) NOT NULL,
staffID INT REFERENCES staff(staffID) NOT NULL,
event_name VARCHAR(200) NOT NULL,
event_date DATE NOT NULL,
start_time TIME NOT NULL,
end_time TIME NOT NULL CHECK(end_time > start_time),
number_of_guest INT CHECK(number_of_guest > 0),
booking_status VARCHAR(200) DEFAULT 'Pending'
							CHECK (booking_status IN 
							('Pending', 'Confirmed', 'Cancelled'))
);


CREATE TABLE service (
serviceID SERIAL PRIMARY KEY,
service_name VARCHAR(200) NOT NULL UNIQUE,
description TEXT,
price DECIMAL(10,2)
		NOT NULL
		CHECK (price >= 0)
);


--junction table
CREATE TABLE event_servive (
event_bookingID INT REFERENCES event_boking(event_bookingID),
serviceID INT REFERENCES service(serviceID),
quantity INT 
		DEFAULT 1
		CHECK (quantity > 0)
);


CREATE TABLE payment (
paymentID SERIAL PRIMARY KEY,
hotel_bookingID INT REFERENCES hotel_booking(hotel_bookingID),
event_bookingID INT REFERENCES event_boking(event_bookingID),
payment_date DATE DEFAULT CURRENT_DATE,
amount INT NOT NULL CHECK(amount >= 0),
payment_method VARCHAR(200) NOT NULL
							CHECK (payment_method IN
							('Cash', 'Card', 'Mobile', 'Bank Transfer')),
payment_status VARCHAR(200) 
	DEFAULT 'Pending'
	CHECK(payment_status IN
	('Cash', 'Mobile Money', 'Bank Tansfer'))
);


CREATE TABLE staff (
staffID SERIAL PRIMARY KEY,
first_name VARCHAR(200)
	NOT NULL,
last_name VARCHAR(200)
	NOT NULL,
phone VARCHAR(200)
	NOT NULL
	UNIQUE,
position VARCHAR(200)
	NOT NULL,
salary DECIMAL(10,2)
	CHECK (salary >= 0)
);


CREATE TABLE room_maintanance (
maintenanceID SERIAL PRIMARY KEY,
roomID INT REFERENCES hotel_room(roomID)
		NOT NULL,
staffID INT REFERENCES staff(staffID)
		NOT NULL,
maintanance_date DATE
		DEFAULT CURRENT_DATE,
description VARCHAR(2000)
		NOT NULL,
maintenance_status VARCHAR(200)
		DEFAULT 'Pending'
		CHECK (maintenance_status IN 
		('Pending', 'Completed'))
);