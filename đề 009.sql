-- tạo database 

create database hackathon;
use hackathon;
-- tạo bảng  Passengers
create table Passengers (
passenger_id varchar(5) primary key not null ,
full_name varchar(100) not null ,
email varchar(100) not null unique ,
phone varchar(15) not null unique
);
-- tạo bảng  airline

create table airline (
airline_id varchar(5) primary key not null, 
airline_name varchar(100) not null unique
);
-- tạo bảng  Flights

create table Flights(
flight_id varchar(5) primary key not null ,
route_name varchar(100) not null ,
airline_id varchar(5) not null,
foreign key (airline_id) references airline(airline_id),
ticket_price decimal(10,2)  not null,
available_seats int not null 
);
-- tạo bảng  Bookings

create table Bookings(
booking_id int primary key not null auto_increment,
passenger_id varchar(5) not null ,
foreign key (passenger_id) references Passengers(passenger_id),
flight_id varchar(5) not null ,
foreign key (flight_id) references Flights(flight_id),
unique(flight_id,passenger_id),
status varchar(20) not null check(status='Booked'or status='Boarded' or status='Cancelled'),
booking_date date not null 
);

-- thêm dữ liệu cho  bảng Passengers
insert into Passengers
values
('P01','Trần Văn Bình','binh.tv@gmail.com',0981111111),
('P02','Lê Thị Hoa','hoa.lt@gmail.com',0982222222),
('P03','Nguyễn Trọng Tuấn','tuan.nt@gmail.com',0983333333),
('P04','Hoàng Minh Châu','chau.hm@gmail.com',0984444444),
('P05','Đinh Kiều Oanh','oanh.dk@gmail.com',0985555555);

-- thêm dữ liệu cho  bảng airline
insert into airline
values
('A01','Vietnam Airlines'),
('A02','VietJet Air'),
('A03','Bamboo Airways'),
('A04','Pacific Airlines');

-- thêm dữ liệu cho  bảng  Flights
insert into Flights
values
('F01','HN-HCM','A01',2500000,50),
('F02','HN-DN','A01',1500000,30),
('F03','HCM-DN','A02',1200000,40),
('F04','HN-PQ','A03',3000000,20),
('F05','HCM-DL','A04',1000000,15);

-- thêm dữ liệu cho  bảng  Bookings
insert into Bookings
values
(1,'P01','F01','Booked','2025-10-01'),
(2,'P02','F03','Boarded','2025-10-02'),
(3,'P01','F02','Boarded','2025-10-03'),
(4,'P04','F05','Cancelled','2025-10-04'),
(5,'P05','F01','Booked','2025-10-05');
-- hamf cập nhật c3
update  Flights
set available_seats=available_seats+10;
update  Flights
set ticket_price=ticket_price*1.05;

 -- hàm cập nhật c4 
 
update Passengers
set phone=0999999999
where passenger_id='P03';

-- hàm xóa các bản ghi đặt vé trong bảng booking có trạng thái là cancelled và được đặt trước ngày 2025-10-03 xóa câu 5
delete from Bookings
where status='Cancelled'
and booking_date>'2025-10-03';
-- liệt kê các chuyến bay gồm flight_id,route_name,ticket_price có giá vé từ 1200000 đến 2500000 và có available_seats>0

select flight_id,route_name,ticket_price
from Flights
where available_seats>0
and (ticket_price>1200000 and ticket_price<2500000);

-- lấy thông tin full_name,email của những hành khách có họ trần 
select full_name,email
from Passengers
where full_name like 'Trần%';
-- hiển thị dnh sách các vé đã đặt gômf booking_id,passenger_id,booking_date.sắp xếp theo booking_date giảm dần 
select booking_id,passenger_id,booking_date
from Bookings
order by booking_date desc;
-- lấy râ 3 chuyến bay có giá vé đắt nhất trong hệ thống 

select *
from Flights
order by ticket_price desc
limit 3;

-- hiển thị danh sách route_name,available_seats từ flights,bỏ qua 2 chuyến bayt đầu tiên và lấy  r 2 chuyến bay tiếp theo 
select route_name,available_seats
from Flights
limit 2
offset 2;

-- select 11

-- select booking_id,full_name,route_name,booking_date
-- from 

-- c12
-- select a.airline_name
-- câu 13
-- select 
-- status,sum(total_bookings)
-- from Bookings
-- where sum(total_bookings)
-- c15
-- select flight_id,route_name,ticket_price
-- from Flights
-- where ticket_price<avg(ticket_price);

-- c16
-- select full_name,phone
-- from Passengers
-- where -- 