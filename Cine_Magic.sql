create database Cine_Magic;
use Cine_Magic;

create table movies (
	id int primary key auto_increment,
    title varchar(100),
    duration_minutes int,
    age_restriction int default 0 check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
	id int primary key auto_increment,
    name varchar(20),
    max_seats int,
    status varchar(20) default ('active') check(status in ('active', 'maintenance'))
);

create table showtimes (
	id int primary key auto_increment,
    movie_id int not null,
    foreign key (movie_id) references movies (id),
    room_id int not null,
    foreign key (room_id) references rooms (id),
    show_time datetime,
    ticket_price int check(ticket_price >= 0)
);

create table bookings (
	id int primary key auto_increment,
    showtime_id int not null,
    customer_name varchar(20),
    phone varchar(15) not null,
    booking_date date default(current_date),
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

insert into movies
values
(null, 'Mortal Kombat: Cuộc Chiến Sinh Tử II', 116, 18),
(null, 'Mandalorian & Grogu', 132,  13),
(null, 'Shin – Cậu Bé Bút Chì: Quậy Tung! Vương Quốc Nguệch Ngoạc Và 4 Dũng Sĩ Bất Ổn', 104, 0),
(null, 'Yêu Nữ Thích Hàng Hiệu 2 (The Devil Wears Prada 2)', 110, 13);

insert into rooms
values
(null, 'P01', 150, 'active'),
(null, 'P02', 180, 'maintenance'),
(null, 'P03', 120, 'active');

insert into showtimes
values
(null, 1, 1, '2026-05-01 10:00:00', 90000),
(null, 2, 3, '2026-05-01 13:00:00', 100000),
(null, 4, 1, '2026-05-01 16:00:00', 80000),
(null, 1, 3, '2026-05-01 19:00:00', 120000),
(null, 3, 1, '2026-05-02 10:00:00', 95000);

insert into bookings (showtime_id, customer_name, phone)
values
(1, 'Nguyen Van A', '0900000001'),
(2, 'Tran Thi B', '0900000002'),
(3, 'Le Van C', '0900000003'),
(4, 'Pham Thi D', '0900000004'),
(5, 'Hoang Van E', '0900000005'),
(1, 'Do Thi F', '0900000006'),
(2, 'Vu Van G', '0900000007'),
(3, 'Bui Thi H', '0900000008'),
(4, 'Dang Van I', '0900000009'),
(5, 'Ngo Thi K', '0900000010');

update rooms
set status = 'maintenance'
where id = 1;

update showtimes
set room_id = 2
where room_id = 1;

set sql_safe_updates = 0;
delete from bookings
where phone = '0987654321';

delete from bookings
where showtime_id in (
	select id from showtimes
    where movie_id = 3
);

delete from showtimes
where movie_id = 3;

delete from movies 
where id = 3;

select * from movies
where duration_minutes between 90 and 120;

select * from bookings
where showtime_id = 2
order by booking_date desc;

select * from movies
where age_restriction = 18 
	or duration_minutes > 150;

select * from showtimes 
where ticket_price > 100000
	and month(show_time) = month(current_date) 
    and year(show_time) = year(current_date());