create database db_jb_ioc_260310_de1;
-- table customer
create table Customer(
	customer_id varchar(5) not null primary key,
	customer_full_name varchar(100) not null,
	customer_email varchar(100) not null unique,
	customer_phone varchar(15) not null,
	customer_address varchar(255) not null
);

create type status_type as enum('Booked', 'Available');

create table Room(
	room_id	varchar(5) not null primary key,
	room_type varchar(50) not null,
	room_price decimal(10,2) not null,
	room_status status_type not null,
	room_area decimal(10,2) check(room_area>0)	
);

create table Booking(
	booking_id serial not null primary key,
	customer_id varchar(5) not null references Customer(customer_id),
	room_id varchar(5) not null references Room(room_id),
	check_in_date date not null,
	check_out_date date not null,
	total_amount decimal(10,2)
);

create table Payment(
	payment_id serial not null primary key,
	booking_id int not null references Booking(booking_id),
	payment_method varchar(50) not null,
	payment_date date not null,
	payment_amount decimal(10,2) not null
);

-- insert data Customer
insert into Customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address) values
('C001','Nguyễn Anh Tú','tu.nguyen@example.com','0912345678','Hanoi,Vietnam'),
('C002','Trần Thị Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Lê Minh Hoàng','hoang.le@example.com','0923456789','Danang, Vietnam'),
('C004','Phạm Hoàng Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vũ Minh Thu','thu.vu@example.com','0945678901','Hai Phong, Vietnam');

-- insert Room 
insert into Room(room_id,room_type,room_price,room_status,room_area) values
('R001','Single',100.0,'Available',25),
('R002','Double',150.0,'Booked',40),
('R003','Suite',250.0,'Available',60),
('R004','Single',120.0,'Booked',30),
('R005','Double',160.0,'Available',35);

insert into Room(room_id,room_type,room_price,room_status,room_area) values
('R007','Single',100.0,'Available',33),
('R008','Double',150.0,'Booked',44),
('R009','Suite',250.0,'Available',55),
('R010','Single',120.0,'Booked',66),
('R011','Double',160.0,'Available',77);

-- insert Booking
insert into Booking(customer_id,room_id,check_in_date,check_out_date,total_amount) values
('C001','R001','2025-03-01','2025-03-05',400.0),
('C002','R002','2025-03-02','2025-03-06',600.0),
('C003','R003','2025-03-03','2025-03-07',1000.0),
('C004','R004','2025-03-04','2025-03-08',480.0),
('C005','R005','2025-03-05','2025-03-09',800.0);

-- insert Payment
insert into Payment(booking_id,payment_method,payment_date,payment_amount) values
(1,'Cash','2025-03-05',400.0),
(2,'Credit Card','2025-03-06',600.0),
(3,'Bank Transfer','2025-03-07',1000.0),
(4,'Cash','2025-03-08',480.0),
(5,'Credit Card','2025-03-09',800.0);

/*
3. Cậpnhậtdữliệu(6điểm)Viếtcâulệnh UPDATE đểcậpnhậtlại total_amount trong
bảng Booking theocôngthức: total_amount = total_amount *0.9chonhữngbản
ghicóngàycheck_intrướcngày3/3/2025
*/
select * from Booking;

update Booking set total_amount = total_amount*0.9 where check_in_date < '2025-03-03';

/*
4. Xóadữliệu(6điểm)Viếtcâulệnh DELETE đểxóacácthanhtoántrongbảng Payment 
nếu:
◦ Phươngthứcthanhtoán( payment_method )là"Cash".
◦ Vàtổngtiềnthanhtoán( payment_amount )nhỏhơn500.
*/
select * from Payment;

delete from Payment where payment_method = 'Cash' and payment_amount<500;

/*
5. (3điểm)Lấythôngtinkháchhànggồm:mãkháchhàng,họtên,email,sốđiệnthoạiđược
sắpxếptheohọtênkháchhànggiảmdần.
*/
select customer_id, customer_full_name, customer_email, customer_phone
from Customer order by customer_full_name desc;

/*
6. (3điểm)Lấythôngtincácphòngkháchsạngồm:mãphòng,loạiphòng,giáphòngvàdiện
tíchphòng,sắpxếptheodiệntíchphòngtăngdần.
*/
select room_id, room_type, room_price, room_area 
from Room order by room_area asc;

/*
7. (3điểm)Lấythôngtinkháchhàngvàphòngkháchsạnđãđặtgồm:họtênkháchhàng,mã
phòng,ngàynhậnphòngvàngàytrảphòng.
*/

select * from Booking;

select c.customer_full_name,r.room_id,b.check_in_date,b.check_out_date
from Customer c join Booking b on c.customer_id=b.customer_id
join Room r on b.room_id=r.room_id;

/*
8. (3điểm)Lấydanhsáchkháchhàngvàtổngtiềnđãthanhtoánkhiđặtphòng,gồmmãkhách
hàng,họtênkháchhàng,phươngthứcthanhtoánvàsốtiềnthanhtoán,sắpxếptheosốtiền
thanhtoántăngdần.
*/
select * from Payment;

select c.customer_id, c.customer_full_name,p.payment_method, sum(p.payment_amount) as "total_paid"
from Customer c join Booking b on c.customer_id=b.customer_id
join Payment p on b.booking_id=p.booking_id
group by c.customer_id,p.payment_method
order by sum(p.payment_amount) asc;

/*
9. (3điểm)Lấytấtcảthôngtinkháchhàngtừvịtríthứ2đếnthứ4trongbảngCustomerđược
sắpxếptheotênkháchhàng(Z-A).
*/
select * from Customer 
order by customer_full_name desc
limit 3 offset 1;

select * from Customer order by customer_full_name desc

/*
10. (5điểm)Lấydanhsáchkháchhàngđãđặtítnhất2phònggồm:mãkháchhàng,họtên
kháchhàngvàsốlượngphòngđãđặt.
*/
select c.customer_id,c.customer_full_name,count(*) as "total_room_booked"
from Customer c join Booking b on c.customer_id=b.customer_id
group by c.customer_id
having count(*)>=2;

/*
11. (5điểm)Lấydanhsáchcácphòngtừngcóítnhất3kháchhàngđặt,gồmmãphòng,loại
phòng,giáphòngvàsốlầnđãđặt.
*/

-- Easy: 1 khách hàng đặt 3 lần vẫn được
select r.room_id,r.room_type,r.room_price,count(*) as "booking_times"
from Room r join Booking b on r.room_id=b.room_id
group by r.room_id
having count(*)>=3;

-- complex: Chỉ tính các khách hàng khác nhau đặt 3 lần trở lên
-- Đầu tiên nhóm lại theo mã phòng, loại bỏ mã khách hàng trùng nhau (vì chỉ cùng 1 người đặt)

select r.room_id,r.room_type,r.room_price,count(*) as "booking_times"
from Room r join Booking b on r.room_id=b.room_id where r.room_id in
(
select room_id from Booking
group by room_id
having count(distinct customer_id)>=3
)
group by r.room_id
having count(*)>=3;

/*
12. (5điểm)Lấydanhsáchcáckháchhàngcótổngsốtiềnđãthanhtoánlớnhơn1000,gồmmã
kháchhàng,họtênkháchhàng,mãphòng,tổngsốtiềnđãthanhtoán.
*/
select c.customer_id,c.customer_full_name,r.room_id, sum(p.payment_amount) as "total_paid"
from Customer c join Booking b on c.customer_id = b.customer_id
join Room r on b.room_id=r.room_id join payment p on b.booking_id=p.booking_id
group by c.customer_id,r.room_id
having sum(p.payment_amount)>=1000;


/*
13. (6điểm)Lấydanhsáchcáckháchhànggồm:mãKH,Họtên,email,sđtcóhọtênchứachữ
"Minh"hoặcđịachỉở"Hanoi".Sắpxếpkếtquảtheohọtêntăngdần.
*/
select * from Customer;

select customer_id,customer_full_name,customer_email,customer_phone 
from Customer where customer_full_name like '%Minh%' or customer_address like '%Hanoi%'
order by customer_full_name asc;

/*
14. (4điểm)Lấydanhsáchthôngtincácphònggồm:mãphòng,loạiphòng,giá,sắpxếptheo
giáphònggiảmdần.Chỉlấy5phòngvàbỏqua5phòngđầutiên(tứclàlấykếtquảcủatrang
thứ2,biếtmỗitrangcó5phòng).
*/
select room_id,room_type,room_price from Room
order by room_price desc
limit 5 offset 5;

-- View
/*
15. (5điểm)Hãytạomộtviewđểlấythôngtincácphòngvàkháchhàngđãđặt,vớiđiềukiện
ngàynhậnphòngnhỏhơnngày2025-03-04.Cầnhiểnthịcácthôngtinsau:Mãphòng,Loại
phòng,Mãkháchhàng,họtênkháchhàng
*/
create view v_customer_room_booked
as
select r.room_id,r.room_type,c.customer_id,c.customer_full_name
from Room r join Booking b on r.room_id=b.room_id join Customer c on b.customer_id=c.customer_id
where b.check_in_date <'2025-03-04';

/*
16. (5điểm)Hãytạomộtviewđểlấythôngtinkháchhàngvàphòngđãđặt,vớiđiềukiệndiện
tíchphònglớnhơn30m².Cầnhiểnthịcácthôngtinsau:Mãkháchhàng,Họtênkhách
hàng,Mãphòng,Diệntíchphòng,Ngàynhậnphòng
*/
create view v_customer_room_booked_area
as
select c.customer_id,c.customer_full_name,r.room_id,r.room_area,b.check_in_date
from Room r join Booking b on r.room_id=b.room_id join Customer c on b.customer_id=c.customer_id
where r.room_area > 30;


/* Trigger
17. (5điểm)Hãytạomộttriggercheck_insert_bookingđểkiểmtradữliệumốikhichènvào
bảngBooking.Kiểmtranếungàyđặtphòngmàsaungàytrảphòngthìthôngbáolỗivớinội
dung“Ngàyđặtphòngkhôngthểsaungàytrảphòngđược!”vàhủythaotácchèndữliệu
vàobảng.
*/
create or replace function f_check_insert_booking()
returns trigger as $$
begin
	if new.check_out_date<new.check_in_date then
		raise exception 'Ngày đặt phòng không thể sau ngày trả phòng';
	end if;
	return null;
end; $$ language plpgsql;

create or replace trigger check_insert_booking
before insert on Booking
for each row
execute function f_check_insert_booking();

/*
18. (5điểm)Hãytạomộttriggercótênlàupdate_room_status_on_bookingđểtựđộngcập
nhậttrạngtháiphòngthành"Booked"khimộtphòngđượcđặt(khicóbảnghiđượcINSERT
vàobảngBooking).
*/
select * from Room;

create or replace function f_update_room_status_on_booking()
returns trigger as $$
begin
	update Room set room_status='Booked' where room_id=new.room_id;
	return new;
end; $$ language plpgsql;

create or replace trigger update_room_status_on_booking
after insert on Booking
for each row
execute function f_update_room_status_on_booking();

/*
19. (5điểm)Viếtstoreprocedurecótênadd_customerđểthêmmớimộtkháchhàngvớiđầy
đủcácthôngtincầnthiết.
*/
create or replace procedure add_customer(
	p_customer_id varchar(5),
	p_customer_full_name varchar(100),
	p_customer_email varchar(100),
	p_customer_phone varchar(15),
	p_customer_address varchar(255)
)language plpgsql
as $$
begin
	insert into Customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address) values
	(p_customer_id,p_customer_full_name,p_customer_email,p_customer_phone,p_customer_address);
end; $$; 

/*
20. (5điểm)HãytạomộtStoredProcedurecótênlàadd_paymentđểthựchiệnviệcthêm
mộtthanhtoánmớichomộtlầnđặtphòng.
*/
select * from payment;

create or replace procedure add_payment(
	p_booking_id int,
	p_payment_method varchar(50),
	p_payment_amount decimal(10,2),
	p_payment_date date
)language plpgsql
as $$
begin
	insert into Payment(booking_id,payment_method,payment_date,payment_amount) values
	(p_booking_id,p_payment_method,p_payment_date,p_payment_amount);
end; $$;

