create database Tests;
use Tests;

create table passenger(
passenger_name varchar(100),
category varchar(100),
gender enum("male","female"),
boarding_station varchar(100),
destination_station varchar(100),
distance int,
compartment enum("ac","non-ac")
) ;   
insert into passenger values("sam","general","male","chennai","bangalore",350,"ac");
insert into passenger values("charlie","tatkal","male","hyderabad","mumbai",700,"non-ac"),
("tina","general","female","bangalore","goa",600,"ac"),
("carl","general","male","mumbai","chennai",1500,"ac"),
("sarah","tatkal","female","goa","trivandrum",1000,"ac"),
("john","general","male","hyderabad","nagpur",500,"non-ac"),
("linda","tatkal","female","mumbai","goa",700,"ac"),
("mike","tatkal","male","bangalore","hyderabad",500,"non-ac"),
("chris","general","male","nagpur","pune",700,"non-ac");


select count(*) from passenger;
select * from passenger where distance>=600 and gender ="male";
select * from passenger where distance>=600 and gender<="female";


select count(*) total_count
from passenger
where passenger_name like 's%';

select *from passenger where distance<=500;

select *from passenger where compartment ="ac";
select *from passenger where compartment ="non-ac";

select *from passenger where boarding_station ="mumbai";

select passenger_name,boarding_station,destination_station
from passenger
where category = 'tatkal';

select passenger_name
from passenger
where Destination_Station in ('Bangalore', 'Chennai', 'Nagpur');

create table amount(
xcompartment enum("ac","non-ac"),
xdistance int,
Price int
)
insert into amount values("AC",350,770);
insert into amount values("AC",500,1100),
("AC",600,1320),
("AC",700,1540),
("AC",1000,2200),
("AC",1200,2640),
("AC",1500,3300),
("Non-AC",350,434),
("Non-AC",500,620),
("Non-AC",600,744),
("Non-AC",700,868),
("Non-AC",1000,1240),
("Non-AC",1200,1488),
("Non-AC",1500,1860);

select MIN(Price) as min_ac_price
from amount
where xcompartment = 'ac';

select max(Price) as max_non_ac_price
from amount
where xcompartment = 'non-ac';

select passenger_name,price
from passenger join amount on compartment=xcompartment and distance=xdistance
where boarding_station='chennai'and destination_station='bangalore'and compartment='ac';

select count(*) from  passenger where category = 'Tatkal';

select distinct boarding_station from passenger where category = 'General';

select max(price) from amount where xcompartment in ('ac','non-ac');

select *from passenger where distance=700;

select *from passenger where boarding_station='hyderab';

select Gender, count(*) from PASSENGER group by Gender;

SELECT CONCAT(passenger_name,'__', Gender,'__', boarding_station) AS PassengerDetails FROM passenger;

select *from passenger where  passenger_name = 'Linda' and boarding_station = 'Mumbai' and destination_station = 'Goa';

select count(distinct boarding_station) from passenger;