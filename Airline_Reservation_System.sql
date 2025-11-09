DROP DATABASE IF EXISTS indian_airline;
CREATE DATABASE Indian_Airline;
USE Indian_Airline;

CREATE TABLE Flights(
		Flight_id int auto_increment primary Key,
        flight_number varchar(50) unique not null, 
        Origin varchar(100) not null,
        destination  varchar(100) not null,
        departure_time datetime not null,
        arrival_time datetime not null,
        capacity int not null
);

CREATE TABLE Passangers( 
		Passanger_id int auto_increment primary key,
        First_name Varchar(100) not null,
        Last_name Varchar(100) not null,
        email Varchar(50) unique not null,
        loyalty_points int not null
);

CREATE TABLE Bookings(
		booking_id  int auto_increment primary key,
        flight_id int not null,
        Passanger_id int not null,
        booking_date datetime default Now(),
        status enum('CONFIRMED','PENDING','CANCELLED') default 'PENDING', 
		foreign key(flight_id) references Flights(flight_id) on update cascade on delete cascade ,
        foreign key(Passanger_id) references Passangers(Passanger_id) on update cascade on delete cascade 
	);
    
CREATE TABLE Payments(
		payment_id int auto_increment primary key,
        booking_id int  unique not null,
        amount Decimal(10,2),
        payment_date datetime default now(),
        status enum('PAID','UNPAID','REFUND') default 'UNPAID',
        foreign key(booking_id) references Bookings(booking_id) ON update cascade on delete cascade
);

-- ADD flight manaual in the flights table --
-- 50 Sample Flight Records
INSERT INTO Flights (flight_number, origin, destination, departure_time, arrival_time, capacity) VALUES
('AI101','Delhi','Mumbai','2025-10-01 06:00:00','2025-10-01 08:00:00',180),
('AI102','Mumbai','Bangalore','2025-10-01 09:00:00','2025-10-01 11:00:00',150),
('AI103','Delhi','Chennai','2025-10-01 12:00:00','2025-10-01 15:00:00',200),
('AI104','Bangalore','Mumbai','2025-10-01 14:00:00','2025-10-01 16:00:00',160),
('AI105','Chennai','Delhi','2025-10-01 16:30:00','2025-10-01 19:30:00',200),
('AI106','Mumbai','Delhi','2025-10-02 06:00:00','2025-10-02 08:00:00',180),
('AI107','Delhi','Kolkata','2025-10-02 09:00:00','2025-10-02 12:00:00',190),
('AI108','Kolkata','Mumbai','2025-10-02 13:00:00','2025-10-02 16:00:00',175),
('AI109','Bangalore','Chennai','2025-10-02 15:00:00','2025-10-02 17:00:00',160),
('AI110','Chennai','Bangalore','2025-10-02 18:00:00','2025-10-02 20:00:00',160),
('AI111','Delhi','Mumbai','2025-10-03 06:00:00','2025-10-03 08:00:00',180),
('AI112','Mumbai','Bangalore','2025-10-03 09:00:00','2025-10-03 11:00:00',150),
('AI113','Delhi','Chennai','2025-10-03 12:00:00','2025-10-03 15:00:00',200),
('AI114','Bangalore','Mumbai','2025-10-03 14:00:00','2025-10-03 16:00:00',160),
('AI115','Chennai','Delhi','2025-10-03 16:30:00','2025-10-03 19:30:00',200),
('AI116','Mumbai','Delhi','2025-10-04 06:00:00','2025-10-04 08:00:00',180),
('AI117','Delhi','Kolkata','2025-10-04 09:00:00','2025-10-04 12:00:00',190),
('AI118','Kolkata','Mumbai','2025-10-04 13:00:00','2025-10-04 16:00:00',175),
('AI119','Bangalore','Chennai','2025-10-04 15:00:00','2025-10-04 17:00:00',160),
('AI120','Chennai','Bangalore','2025-10-04 18:00:00','2025-10-04 20:00:00',160),
('AI121','Delhi','Hyderabad','2025-10-05 06:30:00','2025-10-05 08:30:00',180),
('AI122','Hyderabad','Delhi','2025-10-05 09:30:00','2025-10-05 11:30:00',180),
('AI123','Mumbai','Chennai','2025-10-05 12:00:00','2025-10-05 14:00:00',170),
('AI124','Chennai','Mumbai','2025-10-05 15:00:00','2025-10-05 17:00:00',170),
('AI125','Bangalore','Delhi','2025-10-05 18:00:00','2025-10-05 21:00:00',190),
('AI126','Delhi','Bangalore','2025-10-06 06:00:00','2025-10-06 09:00:00',190),
('AI127','Kolkata','Chennai','2025-10-06 10:00:00','2025-10-06 13:00:00',175),
('AI128','Chennai','Kolkata','2025-10-06 14:00:00','2025-10-06 17:00:00',175),
('AI129','Mumbai','Hyderabad','2025-10-06 18:00:00','2025-10-06 20:00:00',160),
('AI130','Hyderabad','Mumbai','2025-10-06 21:00:00','2025-10-06 23:00:00',160),
('AI131','Delhi','Mumbai','2025-10-07 06:00:00','2025-10-07 08:00:00',180),
('AI132','Mumbai','Bangalore','2025-10-07 09:00:00','2025-10-07 11:00:00',150),
('AI133','Delhi','Chennai','2025-10-07 12:00:00','2025-10-07 15:00:00',200),
('AI134','Bangalore','Mumbai','2025-10-07 14:00:00','2025-10-07 16:00:00',160),
('AI135','Chennai','Delhi','2025-10-07 16:30:00','2025-10-07 19:30:00',200),
('AI136','Mumbai','Delhi','2025-10-08 06:00:00','2025-10-08 08:00:00',180),
('AI137','Delhi','Kolkata','2025-10-08 09:00:00','2025-10-08 12:00:00',190),
('AI138','Kolkata','Mumbai','2025-10-08 13:00:00','2025-10-08 16:00:00',175),
('AI139','Bangalore','Chennai','2025-10-08 15:00:00','2025-10-08 17:00:00',160),
('AI140','Chennai','Bangalore','2025-10-08 18:00:00','2025-10-08 20:00:00',160),
('AI141','Delhi','Hyderabad','2025-10-09 06:30:00','2025-10-09 08:30:00',180),
('AI142','Hyderabad','Delhi','2025-10-09 09:30:00','2025-10-09 11:30:00',180),
('AI143','Mumbai','Chennai','2025-10-09 12:00:00','2025-10-09 14:00:00',170),
('AI144','Chennai','Mumbai','2025-10-09 15:00:00','2025-10-09 17:00:00',170),
('AI145','Bangalore','Delhi','2025-10-09 18:00:00','2025-10-09 21:00:00',190),
('AI146','Delhi','Bangalore','2025-10-10 06:00:00','2025-10-10 09:00:00',190),
('AI147','Kolkata','Chennai','2025-10-10 10:00:00','2025-10-10 13:00:00',175),
('AI148','Chennai','Kolkata','2025-10-10 14:00:00','2025-10-10 17:00:00',175),
('AI149','Mumbai','Hyderabad','2025-10-10 18:00:00','2025-10-10 20:00:00',160),
('AI150','Hyderabad','Mumbai','2025-10-10 21:00:00','2025-10-10 23:00:00',160);

SELECT*from Flights;

-- Add Passenger details --

INSERT INTO Passangers (First_name, Last_name, Email, Loyalty_points) VALUES
('Danielle', 'Johnson', 'danielle.johnson1825@gmail.com', 4506),
('Joshua', 'Walker', 'joshua.walker4013@yahoo.com', 2286),
('Jill', 'Rhodes', 'jill.rhodes1680@airmail.com', 1424),
('Patricia', 'Miller', 'patricia.miller9675@outlook.com', 520),
('Robert', 'Johnson', 'robert.johnson489@gmail.com', 3582),
('Jeffery', 'Wagner', 'jeffery.wagner3812@airmail.com', 9863),
('Anthony', 'Gonzalez', 'anthony.gonzalez435@airmail.com', 3257),
('Debra', 'Gardner', 'debra.gardner8929@outlook.com', 3611),
('Jeffrey', 'Lawrence', 'jeffrey.lawrence7360@airmail.com', 4557),
('Lisa', 'Smith', 'lisa.smith107@yahoo.com', 6924),
('Linda', 'Wolfe', 'linda.wolfe5575@hotmail.com', 2547),
('Matthew', 'Moore', 'matthew.moore3528@hotmail.com', 1674),
('Susan', 'Rogers', 'susan.rogers1520@outlook.com', 1584),
('Christopher', 'Davis', 'christopher.davis5882@hotmail.com', 9891),
('Melanie', 'Munoz', 'melanie.munoz4334@gmail.com', 7527),
('Lindsay', 'Blair', 'lindsay.blair8786@gmail.com', 6201),
('Amanda', 'Dudley', 'amanda.dudley1292@airmail.com', 4803),
('Nicholas', 'Arnold', 'nicholas.arnold5926@airmail.com', 3150),
('Maria', 'Montgomery', 'maria.montgomery1140@gmail.com', 3733),
('Michelle', 'Ray', 'michelle.ray4742@gmail.com', 3814),
('Janet', 'Williams', 'janet.williams1655@outlook.com', 4554),
('Jeremy', 'Roberts', 'jeremy.roberts7429@hotmail.com', 2664),
('Christopher', 'Hall', 'christopher.hall6066@hotmail.com', 3432),
('Craig', 'Ramirez', 'craig.ramirez4375@gmail.com', 9980),
('Cynthia', 'Diaz', 'cynthia.diaz2804@airmail.com', 4010),
('Mitchell', 'Clark', 'mitchell.clark2678@outlook.com', 6216),
('Joseph', 'Zuniga', 'joseph.zuniga4423@airmail.com', 3598),
('Deborah', 'Lynch', 'deborah.lynch5314@gmail.com', 3752),
('George', 'Daniel', 'george.daniel526@hotmail.com', 6572),
('Frank', 'Gray', 'frank.gray4387@gmail.com', 3456),
('Veronica', 'Bowman', 'veronica.bowman9293@hotmail.com', 3483),
('Angela', 'Cohen', 'angela.cohen4925@yahoo.com', 5442),
('Ronald', 'Murphy', 'ronald.murphy3818@outlook.com', 7546),
('Barbara', 'Ortiz', 'barbara.ortiz4470@yahoo.com', 6071),
('Charles', 'Perez', 'charles.perez1413@gmail.com', 4177),
('Kelly', 'Henderson', 'kelly.henderson8103@gmail.com', 8335),
('Steven', 'Parker', 'steven.parker6240@airmail.com', 1473),
('Nancy', 'Scott', 'nancy.scott2213@gmail.com', 6849),
('Peter', 'Wright', 'peter.wright2600@yahoo.com', 792),
('Diane', 'Stevens', 'diane.stevens6725@hotmail.com', 9934),
('Edward', 'Long', 'edward.long9285@outlook.com', 2355),
('Sharon', 'Bell', 'sharon.bell5481@hotmail.com', 8653),
('Gregory', 'Reed', 'gregory.reed7842@airmail.com', 4277),
('Jessica', 'Ward', 'jessica.ward3816@airmail.com', 6199),
('Mark', 'Lopez', 'mark.lopez4717@yahoo.com', 2053),
('Christina', 'Foster', 'christina.foster8223@gmail.com', 1727),
('Kevin', 'Howard', 'kevin.howard1408@outlook.com', 9033),
('Elizabeth', 'Brooks', 'elizabeth.brooks4661@hotmail.com', 7732),
('Brian', 'Evans', 'brian.evans6992@airmail.com', 5012),
('Sandra', 'Russell', 'sandra.russell1138@gmail.com', 2839),
('Paul', 'Nelson', 'paul.nelson8829@outlook.com', 6641),
('Rebecca', 'Hayes', 'rebecca.hayes2211@yahoo.com', 9237),
('Jason', 'Fisher', 'jason.fisher9966@airmail.com', 1390),
('Megan', 'Ross', 'megan.ross1944@outlook.com', 3286),
('Andrew', 'Simmons', 'andrew.simmons2166@hotmail.com', 5621),
('Laura', 'Ward', 'laura.ward8753@airmail.com', 8265),
('Thomas', 'Price', 'thomas.price4215@outlook.com', 7599),
('Emily', 'Cruz', 'emily.cruz3627@gmail.com', 9781),
('Eric', 'Cook', 'eric.cook7558@hotmail.com', 4325),
('Stephanie', 'Ramos', 'stephanie.ramos4487@airmail.com', 1112),
('Jonathan', 'Barnes', 'jonathan.barnes3302@yahoo.com', 2954),
('Kimberly', 'Perry', 'kimberly.perry4149@outlook.com', 6835),
('Scott', 'Bailey', 'scott.bailey7699@gmail.com', 8439),
('Carol', 'Rivera', 'carol.rivera4550@hotmail.com', 2497),
('Brandon', 'Kelly', 'brandon.kelly6942@airmail.com', 3985),
('Teresa', 'Powell', 'teresa.powell9339@outlook.com', 1521),
('Larry', 'Flores', 'larry.flores4310@gmail.com', 9377),
('Rachel', 'Ward', 'rachel.ward1799@yahoo.com', 8875),
('Patrick', 'Bennett', 'patrick.bennett7780@airmail.com', 4722),
('Julie', 'Turner', 'julie.turner9207@hotmail.com', 3126),
('Dennis', 'Rivera', 'dennis.rivera2178@yahoo.com', 5655),
('Donna', 'Hughes', 'donna.hughes4812@airmail.com', 2481),
('Jose', 'Cox', 'jose.cox3830@gmail.com', 6999),
('Martha', 'Diaz', 'martha.diaz5801@outlook.com', 1937),
('Timothy', 'Patterson', 'timothy.patterson1949@airmail.com', 8772),
('Pamela', 'Hernandez', 'pamela.hernandez8851@yahoo.com', 3490),
('Kenneth', 'Reyes', 'kenneth.reyes1194@airmail.com', 6254),
('Sara', 'Morgan', 'sara.morgan5408@gmail.com', 2550),
('Donald', 'Peterson', 'donald.peterson8837@outlook.com', 1594),
('Catherine', 'Bell', 'catherine.bell6849@hotmail.com', 7811),
('Adam', 'Bryant', 'adam.bryant4240@yahoo.com', 3022),
('Heather', 'Gonzalez', 'heather.gonzalez7526@airmail.com', 9706),
('Jerry', 'Price', 'jerry.price2832@outlook.com', 4233),
('Janice', 'James', 'janice.james3336@yahoo.com', 1999),
('Sean', 'Russell', 'sean.russell5291@gmail.com', 5016),
('Katherine', 'Mason', 'katherine.mason7450@hotmail.com', 6547),
('Arthur', 'Harrison', 'arthur.harrison9920@airmail.com', 2348),
('Joyce', 'Hunt', 'joyce.hunt1295@outlook.com', 3145),
('Henry', 'Stone', 'henry.stone3779@yahoo.com', 2840),
('Cheryl', 'Palmer', 'cheryl.palmer6841@airmail.com', 4520),
('Walter', 'Sanchez', 'walter.sanchez2796@gmail.com', 8569),
('Ann', 'Cole', 'ann.cole1742@hotmail.com', 9012),
('Bruce', 'Long', 'bruce.long3850@outlook.com', 2436),
('Gloria', 'Howard', 'gloria.howard7735@airmail.com', 6324),
('Joe', 'Butler', 'joe.butler4486@yahoo.com', 7855),
('Theresa', 'Gomez', 'theresa.gomez1797@gmail.com', 5928),
('Raymond', 'Wells', 'raymond.wells1248@outlook.com', 3277),
('Paula', 'Reed', 'paula.reed9364@airmail.com', 8219),
('Alan', 'Sanders', 'alan.sanders1123@yahoo.com', 7468);

select * from Passangers;
 -- ADD flight Details with help of stored procedure --
 Delimiter //
 
 create procedure add_flight(
	IN p_flight_number varchar(50),
    IN p_origin varchar(50),
    IN p_destination varchar(50),
    IN p_departure_time datetime,
    IN p_arrival_time datetime,
    IN p_capacity int
    )
Begin
	insert into Flights ( flight_number,origin,destination,departure_time,arrival_time,capacity)
    values(p_flight_number, p_origin, P_destination, p_departure_time, p_arrival_time, p_capacity);
end //

Delimiter ;


call  add_flight(
    'AI151',                -- flight number
    'Delhi',                -- origin
    'Goa',                  -- destination
    '2025-10-11 07:00:00',  -- departure time
    '2025-10-11 09:30:00',  -- arrival time
    180                     -- capacity
);

select * from Flights;
-- update arrival , departure time and destination -- 

Delimiter //

create procedure Update_flight_details(
			in f_flight_number varchar(50),
            in f_destination varchar(50),
            in f_departure_time datetime,
            in f_arrival_time datetime
)
begin
  update Flights
  set destination = f_destination,
      departure_time = f_departure_time,
	  arrival_time = f_arrival_time
  where flight_number = f_flight_number;
end //
Delimiter ;

Select*from Flights;

call Update_flight_details('AI151','Mumbai','2025-10-11 07:00:00','2025-10-11 09:18:00');

Delimiter //

create procedure Tickect_Bookings(
				in B_flight_id int,
				in B_passanger_id int
                )
Begin
	INSERT INTO Bookings(flight_id,Passanger_id)
    values(B_flight_id,B_passanger_id);
End //

Delimiter ;

call Tickect_Bookings( '1',5);

Select*from Bookings;

Delimiter //


CREATE PROCEDURE Payment_details(
    IN p_amount DECIMAL(10,2),
    IN p_status VARCHAR(10)
)
BEGIN
    DECLARE last_booking_id INT;

    -- get latest booking
    SELECT booking_id 
    INTO last_booking_id
    FROM Bookings
    ORDER BY booking_id DESC
    LIMIT 1;

    -- insert payment
    INSERT INTO Payments (booking_id, amount, status)
    VALUES (last_booking_id, p_amount, p_status);
END //

DELIMITER ;

call Payment_details(5000,'PAID');

Select * from Payments;

DROP Trigger if Exists confirm_tickect

DELIMITER //

create trigger confirm_tickect
after insert on Payments
FOR EACH ROW
BEGIN

	IF new.status ='PAID' THEN
		UPDATE Bookings
		set status='CONFIRMED'
		where booking_id = new.booking_id;
    END IF;
END //

DELIMITER ;

select * from Bookings;

DELIMITER //

create trigger auto_refund
after update on Bookings
FOR EACH ROW
BEGIN

	IF new.status ='CANCELLED' THEN
		UPDATE Payments
		set status='REFUND'
		where booking_id = new.booking_id;
    END IF;
END //

DELIMITER ;

Update Bookings
set status = 'CANCELLED'
where booking_id =1;

Drop procedure if exists get_bookings_by_status;

DELIMITER //

CREATE PROCEDURE get_bookings_by_status(IN p_status VARCHAR(20))
BEGIN
    SELECT 
        F.flight_number, 
        F.origin, 
        F.destination, 
        F.departure_time, 
        F.arrival_time,
        P.first_name,
        P.last_name,
        P.email,
        B.booking_id,
        B.booking_date,
        B.status AS booking_status,
        Pa.payment_id,
        Pa.amount,
        Pa.payment_date,
        Pa.status AS payment_status
    FROM Bookings AS B
    INNER JOIN Flights AS F 
        ON F.flight_id = B.flight_id
    INNER JOIN Passangers AS P
        ON B.passanger_id = P.passanger_id
    INNER JOIN Payments AS Pa
        ON B.booking_id = Pa.booking_id
    WHERE Pa.status = p_status;
END //

DELIMITER ;

CALL get_bookings_by_status('PAID');

SELECT 
    F.flight_number,
    F.capacity,
    COUNT(B.booking_id) AS booked_seats,
    CASE
        WHEN COUNT(B.booking_id) = 0 THEN 'Empty'
        WHEN COUNT(B.booking_id) < F.capacity / 2 THEN 'Low'
        WHEN COUNT(B.booking_id) < F.capacity THEN 'Medium'
        ELSE 'Full'
    END AS booking_status
FROM Flights F
LEFT JOIN Bookings B ON F.flight_id = B.flight_id and B.status = 'CONFIRMED'
GROUP BY F.flight_number;