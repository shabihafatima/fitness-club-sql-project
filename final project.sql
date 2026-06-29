create database fitness_club_membership;
use fitness_club_membership;
Set sql_safe_updates = 0;

Create table Membership_Plans (
Plan_ID int primary KEY auto_increment,
Plan_Name enum("Silver","Gold","Platinum"),
Duration varchar(20) not null,
Price int not null  
);
insert into Membership_Plans  (Plan_Name,Duration,Price) values
 ("Gold",12 ,5000),
 ("Silver",6 ,3000),
 ("Platinum",3 ,1500);
 select * from Membership_Plans;
 

CREATE TABLE Members(
Member_ID INT PRIMARY KEY auto_increment,
Name varchar(100) Not Null,
Age Int check(Age > 18),
Contact Varchar(15) Unique not null,
Join_Date date not null,
Plan_ID int,
foreign key (Plan_ID)references Membership_Plans(Plan_ID)
on delete cascade
on update cascade
);
insert into Members (Name,Age,Contact,Join_Date,Plan_ID) values
 ("Mubbara Iman", 22,"03026311850","2025-03-24",1),
 ("Areeba Qadir", 19,"03006311850","2025-03-25",2),
 ("Maham Shabir", 22,"03036311850","2025-03-14",3),
 ("Zunaira", 21,"03086311850","2025-03-15",1),
 ("Saleha", 20,"03046311850","2025-03-12",2);
 select* from members;
 Select Plan_ID , count(Member_ID) as TotalMembers
 From members
 group by Plan_ID
 Having Count(Member_ID)>1;


create table Attendence(
Attendence_ID int primary key auto_increment,
Member_ID int,
Date Date not null,
Status Enum("Present","Absent") not null,
foreign key (Member_ID)references Members(Member_ID)
on delete cascade
on update cascade
);
insert into  Attendence (Member_ID,Date,Status) values
 (1,"2025-03-29","Present"),
 (2,"2025-03-29","Absent"),
 (3,"2025-03-29","Present"),
 (4,"2025-03-29","Present"),
 (5,"2025-03-29","Absent");
  select * from Attendence ;
  delete from Attendence
  where Member_ID = 5;

Create table Diet_Plans(
Diet_ID int primary key auto_increment,
Diet_Type Varchar(100),
Calories int ,
Member_ID int,
foreign key (Member_ID)references Members(Member_ID)
on delete cascade
on update cascade
);
insert into diet_plans (Member_ID,Diet_Type,Calories) values
(1,"High protein",250),
(2,"Low Carb",200),
(5,"Balanced Diet",220),
(1,"keto diet",250),
(5,"vegetarian diet",200);
select* from diet_plans;
update diet_plans
set calories = 200
where diet_type = "keto diet";

	
create table Payments (
Payment_ID int primary key auto_increment,
Amount int not null check(Amount > 0) ,
Date date not null,
Payment_Method varchar(50) not null,
Member_ID int,
Plan_ID int,
foreign key (Member_ID)references Members(Member_ID)
on delete cascade
on update cascade,
foreign key (Plan_ID)references Membership_Plans(Plan_ID)
on delete cascade
on update cascade
);
insert into Payments (Member_ID,Amount,Date,Payment_Method,Plan_ID ) values
(1,5000,"2025-03-29","Credit Card",1),
(2,3000,"2025-03-28","Cash",2),
(3,1500,"2025-03-27","Debit Card",3),
(4,5000,"2025-03-26","Credit Card",1),
(5,3000,"2025-03-25","Cash",2);
  select* from Payments ;
select  * from Payments 
order by Amount Desc;
select * from Payments
where Amount = ( select max(amount) from payments);

Create table Trainers (
Trainer_ID int primary key auto_increment,
Name Varchar(100) not null,
Specialization Varchar(100),
Contact Varchar(15) unique not null,
Salary int check(Salary > 0)
);
insert into trainers (Name,Specialization,Contact,Salary) values
 ("Hadia Saleem","Weight Training" ,"03028311850",50000),
 ("Faizan Ahmad","Yoga Instructor" ,"03008311850",45000),
 ("Ayaz Ali","Nutrition Expert" ,"03038311850",48000);
 select * from Trainers;


create table Workout_Schedules(
Schedual_ID int primary key auto_increment,
Member_ID int,
Trainer_ID int,
Day varchar(20) not null,
Workout_type varchar(100) not null,
foreign key (Member_ID)references Members(Member_ID)
on delete cascade
on update cascade,
foreign key (Trainer_ID)references Trainers(Trainer_ID)
on delete cascade
on update cascade
);
insert into Workout_Schedules (Member_ID,Trainer_ID,Day,Workout_type ) values
(1,1,"Friday","Cardio"),
(2,2,"Thursday","Yoga"),
(3,3,"Wednesday","Strength Training"),
(4,1,"Friday","Cardio"),
(5,2,"Thursday","Yoga");
select* from Workout_Schedules ;
select Workout_Schedules.Workout_type,Workout_Schedules.Day,
Trainers.Name As Trainer_Name
from Workout_Schedules
join
Trainers on
Workout_Schedules.Trainer_ID= Trainers.Trainer_ID;

Create table Member_Reviews (
Review_ID int primary key auto_increment,
Member_ID int,
Trainer_ID int,
Rating int  check (Rating between 1 and 5 ) ,
Comments text,
foreign key (Member_ID)references Members(Member_ID)
on delete cascade
on update cascade,
foreign key (Trainer_ID)references Trainers(Trainer_ID)
on delete cascade
on update cascade
);
insert into member_reviews (Member_ID,Trainer_ID,Comments,Rating ) values
(1,1,"Excellent Trainer! help me with my fitness goals.",5),
(2,2,"Great yoga sessions, very relazing  .",4),
(3,3,"Highly recommend foe strength Training",5),
(4,1,"very motivating",3),
(5,2 ,"very helpfull",5);
select * from member_reviews;



Create table Equipment(
Equipment_id int primary key auto_increment,
Name varchar(100),
Quantity int not null,
Trainer_ID int,
foreign key (Trainer_ID)references Trainers(Trainer_ID)
on delete cascade
on update cascade
);
insert into Equipment (Trainer_ID,Name,Quantity) values
(1,"Dumbbells",10),
(2,"yoga mat",20),
(3,"Treadmill",5);
select* from Equipment;


truncate table diet_plans;

create table Classes(
Session_ID int primary key auto_increment,
Trainer_ID int,
Session_Name varchar(100),
Schedule_Time time,
foreign key (Trainer_ID)references Trainers(Trainer_ID)
on delete cascade
on update cascade
);
insert into classes (Trainer_ID,Session_Name,Schedule_Time ) values
(3,"Cardio Classes","09:00:00 "),
(2,"Yoga Class","10:00:00 "),
(1,"Strength Training Class","11:00:00 ");
select * from classes ;




