create table vaccine(
vaccine_id serial primary key,
vaccine_name VARCHAR(20),
manufacturer VARCHAR(20),
vaccine_type VARCHAR(15),
numberofdoses int
);
Insert into vaccine(vaccine_name,manufacturer,vaccine_type,numberofdoses)
values('ibuprophene','Kenya','one',20),
('Paracetamol','Rwanda','two',19),
('Fervex','Germany','three',18),
('Ascrolil','France','four',17),
('Avamys','Belgium','five',16),
('Vantolin','Nethelands','six',15),
('Augumentin','Switzerlands','seven',14),
('FEVRIREX','USA','Eight',13),
('Action','UAE','Nine',12),
('Anginovog','Morocco','Ten',11);
select* from vaccine;


 
 

create table suppliers(
supplier_id serial primary key,
supplier_name VARCHAR(200),
contactperson VARCHAR (200),
telephone_number VARCHAR (200),
email VARCHAR (200)
);



INSERT INTO suppliers(supplier_name, contactperson, telephone_number, email)
VALUES ('Justin', 'Neila', '0789554109', 'ish@gmail.com'),
('Samuela','Shema','0788889999','shema@gmail.com'),
('Fanny','Jabo','0788816413','jabo@gmail.com'),
('Irene','Chris','0788834598','irene@gmail.com'),
('Kevine','ish','0799967834','kevine@gmail.com'),
('Zuzu','Adede','0788452312','zulu@gmail.com'),
('Mackenzie','Audace','0789923256','mackenzie@gmail.com'),
('jean','murenzi','0798884455','murenzi12@gmail.com'),
('rukundo','jean','0783332217','rukundojean@gmail.com'),
('rubeba','rwiza','0782367451','rwiza22@gmail.com')
;
select * from suppliers;
  

create table supplier_vaccine(
vaccine_id int references vaccine(vaccine_id),
supplier_id int references suppliers(supplier_id)
); 
insert into supplier_vaccine(vaccine_id,supplier_id)
values(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);



select * from supplier_vaccine;
select s.supplier-, v.vaccine
from Suppliers s 
Inner join
 supplier_vaccine v
On s.supplier_id= v.supplier_id
where supplier_id=2;

create table batche(
batch_id serial primary key,
manufacturing_date date,
expiry_date date,
quantityReceived int,
vaccine_id int references vaccine(vaccine_id)
);
INSERT INTO batche(manufacturing_date,expiry_date,quantityReceived,vaccine_id)
Values('2012-09-15','2013-09-15',100,1),
('2014-09-15','2015-09-15',200,2),
('2016-09-15','2017-09-15',300,3),
('2018-09-15','2019-09-15',400,4),
('2020-09-15','2021-09-15',500,5),
('2022-09-15','2023-09-15',600,6),
('2024-09-15','2025-09-15',700,7),
('2026-09-15','2027-09-15',800,8),
('2028-09-15','2029-09-15',900,9),
('2030-09-15','2031-09-15',1000,10);

drop table  batche;
update batche set quantityReceived = quantityReceived +100 
where batch_id = 2;
--Delete from batche 
--where batch_id=2;
--Delete from batche
--where expiry_date < '2022-08-20';
 --select * from batche
 --where expiry_date<= Current_date + Interval '360 days'
 select b.manufacturing_date,b.expiry_date,b.quantityReceived,v.vaccine_name,v.manufacturer
 from batche b
 INNER JOIN vaccine v
 ON b.vaccine_id =v.vaccine_id
 where v.manufacturer='Rwanda';
 
Create table Health_facilities(
facility_id  serial primary key,
facility_Name varchar(200),
facilityType VARCHAR(200),
District VARCHAR(200),
TelephoneNumber VARCHAR(20)
);
 Insert into health_facilities (facility_name,facilityType,District,TelephoneNumber)
 values ('CHUK','clinic','Nyarugenge','0788122321'),
 ('AVEGA','polyclinic','GASABO','0788866622'),
 ('CAROLS','dinsperer','KICUKIRO','0799993322'),
 ('CROIX-SUD','POLYCLINIC','RUBAVU','0788996654'),
 ('Saint Joseph','CLINIC','NGOMA','0787124534'),
 ('Saint Joseph','DISPENSER','RWAMAGANA','079999999'),
 ('Saint ','POLYCLINIC','NYANZA','0788885555'),
 ('Saint Paul','CLINIC','GISAGARA','078534523'),
 ('Saint Marie','Dispenser','MUSANZE','0783123456');
 
 select * from health_facilities;
 
 

CREATE TABLE staffMembers (
staffID SERIAL PRIMARY KEY,
FullName VARCHAR(200),
Position VARCHAR(200),
Telephone VARCHAR(200),
facility_id INT REFERENCES Health_facilities(facility_id)
);

 INSERT INTO  staffMembers(FullName,Position,telephone,facility_id)
 Values('Jean','HR','0734552398',1),
 ('Rukundo','Dentist','07283948456',2),
 ('Marie','Cardiologist','0748902222',3),
 ('Jane','Generalist','0723098756',4),
 ('Joel','Pedetrician','0788999347',5),
 ('Naomie','Nurse','0723455534',6),
 ('Kelly','Radiologist','0781523458',7),
 ('Kate','Nutrionist','0798763456',8),
 ('Linda','Therapist','0788825967',9),
 ('Rex','Cytotechnologist','0745412345',8);
 
select * from  staffMembers;

CREATE TABLE Distribution (
DistributionID SERIAL PRIMARY KEY,
DistributionDATE DATE,
QuantitDistributed 	INT,
batch_id INT REFERENCES batche (batch_id),
facility_id INT REFERENCES Health_facilities (facility_id)
);
Insert into Distribution(DistributionDATE ,QuantitDistributed,batch_id,facility_id )
Values('2026-12-10',50,1,1),
('2026-01-10',65,2,2),
('2026-02-10',55,3,3),
('2026-03-10',30,4,4),
('2026-04-10',20,5,5),
('2026-05-10',75,6,6),
('2026-06-10',32,7,7),
('2026-07-10',85,8,8),
('2026-08-10',87,9,9),
('2026-09-10',100,9,8);
select * from Distribution;



Select d.DistributionID,v.vaccine_name,hf.facility_Name,d.QuantitDistributed
From Distribution d 
INNER JOIN Batche b
ON d.batch_id=b.batch_id
INNER JOIN Vaccine v
ON b.vaccine_id=v.vaccine_id
INNER JOIN Health_facilities hf
ON d.facility_id=hf.facility_id;



-- answers of  assignment
--Q1 

select  s.supplier_name ,v.vaccine_name
from  supplier_vaccine sv 
inner join suppliers s
on sv.supplier_id= s.supplier_id
inner join vaccine v
on sv.vaccine_id=v.vaccine_id;

--Q2
select hf.facility_Name 
 from Distribution d
 inner join health_facilities hf
 on d.facility_id=hf.facil ity_id
 Inner join batche b
 on d.batch_id=b.batch_id
inner join vaccine v
 on b.vaccine_id=v.vaccine_id
 where v.vaccine_name='Fervex';

--Q3
 select v.vaccine_name
 from Distribution d
 inner join  Health_facilities hf
 on d.facility_id=hf.facility_id
 inner join batche b
 on d.batch_id=b.batch_id
 inner join vaccine v
  on b.vaccine_id=v.vaccine_id
 where hf.facility_Name='CROIX-SUD';

--Q4
select  hf.facility_Name,sum(d.QuantitDistributed) 
from Distribution d
 inner join health_facilities hf
 on d.facility_id=hf.facility_id
 group by hf.facility_Name;


--Q5
select hf.facility_Name,count(sm.FullName)
from health_facilities hf
inner join staffMembers sm
on hf.facility_id=sm.facility_id
group by hf.facility_Name;


--Q6
select hf.facility_Name,count(sm.FullName)
from health_facilities hf
inner join staffMembers sm
on hf.facility_id=sm.facility_id
group by hf.facility_Name
having count(sm.FullName) >1;


--Q7

--Q8
 select hf.facility_Name 
 from Distribution d
 inner join health_facilities hf
 on d.facility_id=hf.facility_id
 where d.QuantitDistributed>65
 group by hf.facility_Name ;

 --class work
 --1
 
 select *from  staffMembers 
 where position ='Therapist';
 
 --2
 
 select count(*) 
 As total_vaccine
 from vaccine ;
 --3
 select max (quantityReceived)
 as highest_quantityRecieved
 from  batche;

 --4
  select  min(quantityReceived)
 as highest_quantityRecieved
 from  batche;

 --5
 select  *
 from batche
 order by quantityReceived asc;
 
 --6
 select sm.FullName,hf.facility_Name
 from health_facilities hf
 Inner join staffMembers sm
 on sm.facility_id=hf.facility_id;

 --subquery
 select * from batche 
 where manufacturing_date= (
 	select min(manufacturing_date)
	 from batche
 );
 



