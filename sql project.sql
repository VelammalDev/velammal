create database  insurance;
use insurance;
-- customer table
create table customer(
customer_id   int primary key,
customer_name varchar(20) not null,
dob date ,
gender varchar(10) check (gender IN("male","female")),
phone varchar(10) unique key,
email varchar(30) unique key,
address varchar(30));
drop table customer;
 insert into customer(customer_id,customer_name,dob,gender,phone,email,address)
 values
 (101,'velu','2006-10-18','female',9363650639,'velammal@gmail.com','tirunelveli'),
 (102,'gayathiri','2006-07-01','female',8940956227,'gayathiri@gamil.com','vallior'),
 (103,'harini','2005-10-23','female',6587439087,'harini@gmail.com','coimbatore'),
 (104,'sangee','2005-11-14','female',6784932453,'sangee@gmail.com','kanyakumari'),
 (105,'petchiamml','2004-12-14','female',8270094034,'petchiammal@gmail.com','alagappapuram'),
 (106,'sudalai','1990-10-12','male',3421657809,'sudalai@gmail.com', 'nagercoil'),
 (107,'muthu lakshmi','2003-10-08','female',9787416068,'muthu@gmail.com','aathukurichi'),
 (108,'nalla muthu','1998-10-12','male',4365790856,'nalla muthu@gmail.com','chennai'),
 (109,'nalan mugundan','2026-05-19','male',null,'nalan mugunthan@gmail.com','sivanthiyapuram'),
 (110,'muthu varshini','2003-07-29','female',9383476308,'muhtu varshini@gmail.com', 'vellore');
 -- create insurance_policy
 create table insurance_policy(
 policy_id int primary key,
 policy_name varchar(20) not null,
 policy_type varchar(20),
 premium_amount decimal(5,2),
 coverage_amount decimal(6,2),
 policy_term int);
 insert into insurance_policy(policy_id,policy_name,policy_type,premium_amount,coverage_amount,policy_term)
 values
 (100,'life Secure','life',12000.00,100000.00,20),
 (102,'health sheild','health',4000.00,80000.00,1),
 (103,'car protect','vehicle',10000.00,100000.00,1),
 (104,'bike secure','vehicle',3000.00,300000.00,1),
 (105,'home care','home',1000.00,100000.00,2),
 (106,'travel safe','travel',2500.00,250000.00,2),
 (107,'family health plus','health',1100.00,100000.00,2),
 (108,'term life gold','life',1800.00,180000.00,2),
 (109,'commercial vehicle','vehicle',22000.00,150000.00,1),
 (110,'home premium','home',1000.00,150000.00,3);
 select*from insurance_policy;
 
-- create table policy_category
create table policy_category(
category_id int primary key,
category_name varchar(15)
);
insert into policy_category(category_id,category_name)
values
(1,'life'),
(2,'health'),
(3,'vehicle'),
(4,'home'),
(5,'travel'),
(6,'education'),
(7,'accident'),
(8,'buisness'),
(9, 'fire'),
(10,'marine');
-- create table agent
create table agent(
agent_id int primary key,
agent_name varchar(15) not null,
phone varchar(10) unique key,
email varchar(20),
commision int);
insert into agent(agent_id,agent_name,phone,email,commision)
values
(101,'krishnan',5467889765,'krishnan@gmail.com',10),
(102,'muthu',9876542308,'lakshmi@gmail.com',12),
(103,'lakshmi',3476897645,'muthu@gmail.com',20),
(104,'varshini',8734562342,'varshini@gmail.com',12),
(105,'mayandi',9754235643,'mayandi@gmail.com',11),
(106,'sneka',9845630845,'snaka@gmail.com',10),
(107,'lawanya',8674083465,'lawan@gmail.com',14),
(108,'gowsalya',9865431254,'gowsi@gmail.com',15),
(109,'velu',3465279865,'velu6523@gmail.com',17),
(110,'gayu',8743562309,'gayu@gmail.com',16);

-- create table branch
create table branch(
branch_id int primary key,
branch_name varchar(25),
city varchar(15),
state varchar(10) check(state IN('tamil nadu','kerala'))
);

insert into branch(branch_id,branch_name,city,state)
values
(1,'chennai branch','chennai','tamil nadu'),
(2,'coimbatore branch','coimbatore','tamil nadu'),
(3,'bangalore branch','bangalore','tamil nadu'),
(4,'kerala branch','kerala','kerala'),
(5,'madurai branch','madurai','tamil nadu'),
(6,'tiruchy branch','tiruchy','tamil nadu'),
(7,'erode branch','erode','tamil nadu'),
(8,'vellore branch','vellore','tamil nadu'),
(9,'hydrabad branch','hydrabad','tamil nadu'),
(10,'tirupur branch', 'tirupur','tamil nadu');

-- create table customer_policy
create table customer_policy(
customer_policy_id int primary key,
customer_id int,
policy_id int,
agent_id int,
issue_date date,
expiry_date date,
status varchar(15),
foreign key (customer_id)references customer(customer_id),
foreign key (agent_id)references agent(agent_id),
foreign key (policy_id)references insurance_policy(policy_id));


insert into customer_policy(customer_policy_id,customer_id,policy_id,agent_id,issue_date,expiry_date,status)
values
(1,101,101,101,'2025-01-24','2027-10-15','active'),
(2,102,102,102,'2024-09-10','2028-10-15','active'),
(3,103,103,103,'2025-05-19','2050-10-15','active'),
(4,104,104,104,'2024-05-10','2025-05-01','expired'),
(5,105,105,105,'2024-04-12','2030-10-18','active'),
(6,106,106,106,'2024-10-23','2026-09-10','pending'),
(7,107,107,107,'2025-10-19','2027-06-10','active'),
(8,108,108,108,'2025-04-20','2032-10-15','active'),
(9,109,109,109,'2025-05-24','2029-10-19','active'),
(10,110,110,110,'2025-10-17','2028-10-19','active');

-- create table nominee
create table nominee(
nominee_id int primary key,
customer_policy_id int,
nominee_name varchar(20),
relationship varchar(20),
phone varchar(10),
foreign key (customer_policy_id) references customer_policy(customer_policy_id) 
);

insert into nominee( nominee_id,customer_policy_id ,nominee_name,relationship,phone)
values
(1,1,'velammal','sister',9363650639),
(2,2,'muthu varshini','sister',9787416068),
(3,3,'sudalai','appa',8270094034),
(4,4,'petchiammal','amma',8940956227),
(5,5,'gayathiri','friend',6798543267),
(6,6,'narmatha','sister',8765342309),
(7,7,'senthil','brother',8765342564),
(8,8,'thillai','brother',4653786525),
(9,9,'mayandi','brother',8736452908),
(10,10,'selvi','friend',9843562309);

-- preimum payment
create table premium_payment(
payment_id int primary key,
customer_policy_id int,
payment_date date,
amount int check (amount<100000),
payment_mode varchar(15),
foreign key (customer_policy_id)references customer_policy(customer_policy_id));
insert into premium_payment( payment_id,customer_policy_id,payment_date,amount,payment_mode)
values
(1,1,'2025-10-10',30000,'upi'),
(2,2,'2025-10-17',40000,'card'),
(3,3,'2025-04-10',50000,'cash'),
(4,4,'2025-05-17',20000,'card'),
(5,5,'2025-08-10',3000,'upi'),
(6,6,'2026-02-01',20000,'net banking'),
(7,7,'2025-10-19',35000,'cash'),
(8,8,'2026-03-30',25000,'upi'),
(9,9,'2025-06-08',80000,'card'),
(10,10,'2025-04-10',70000,'cash');

-- create table claim
create table claim(
claim_id int primary key,
customer_policy_id int,
claim_date date,
claim_amount int,
claim_status varchar(20),
foreign key (customer_policy_id)references customer_policy(customer_policy_id));
insert into claim(claim_id,customer_policy_id,claim_date,claim_amount,claim_status)
values
(1,1,'2025-10-13',50000,'approved'),
(2,2,'2025-04-20',40000,'pending'),
(3,3,'2025-03-24',30000,'rejected'),
(4,4,'2025-06-04',20000,'approved'),
(5,5,'2024-10-12',10000,'approved'),
(6,6,'2025-12-10',24000,'rejected'),
(7,7,'2025-08-28',32000,'pending'),
(8,8,'2025-10-18',25000,'approved'),
(9,9,'2025-10-18',19000,'rejected'),
(10,10,'2025-12-13',37000,'approved');

-- claim document
create table claim_document(
document_id int primary key,
claim_id int,
document_name varchar(20),
upload_date date,
foreign key (claim_id)references claim(claim_id));

insert into claim_document(document_id,claim_id,document_name,upload_date)
values
(1,1,'medical report','2024-02-20'),
(2,2,'hospital bill','2025-10-19'),
(3,3,'fir copy','2025-12-20'),
(4,4,'repair bill','2025-10-10'),
(5,5,'invoice','2026-12-18'),
(6,6,'medical bill','2025-10-23'),
(7,7,'rc copy','2025-09-09'),
(8,8,'claim from','2025-08-10'),
(9,9,'insurance copy','2024-03-30'),
(10,10,'death certificate','2025-08-10');

-- hospital_garage
create table hospital_garage(
provider_id int primary key,
provider_name varchar(20) not null,
provider_type varchar(20),
city varchar(20),
phone varchar(10) unique key);

insert into hospital_garage(provider_id,provider_name,provider_type,city ,phone)
values
(101,'apollo hospital','hospital','chennai',3245768945),
(102,'aravinth hospital','hospital','tirunelveli',8745326785),
(103,'sugam hospital','hospital','vallioor',8940956227),
(104,'yamaha motors garage','garage','vallioor',9363650639),
(105,'city auto garage','garage','tiruchi',8745632459),
(106,'sri vinayaga garage','garage','thoothkudi',6543234567),
(107,'royal auto garage','garage','thirupur',6743542345),
(108,'dental hospital','hospital','chennai',3465786512),
(109,'viyalan hospital','hospital','rathapuram',7645324532),
(110,'ganga hospital','hospital','salem',8745632414);

-- create table policy_benefit
create table policy_benefit(
benefit_id int primary key,
policy_id int,
benefit_name varchar(20),
descrip varchar(25),
foreign key (policy_id)references insurance.insurance_policy(policy_id));
drop table policy_benefit;
insert into policy_benefit(benefit_id,policy_id,benefit_name,descrip)
values
(1,101,'cashless treatment','available'),
(2,102,'accident cover','available'),
(4,104,'roadside accident','available'),
(5,105,'fire protection','available'),
(6,106,'travel assistance','available'),
(7,107,'family cover','available'),
(8,108,'high sum assured','available'),
(9,109,'commercial cover','available'),
(10,110,'home seurity','available');
-- create table renewal
create table renewal(
renewal_id int  primary key,
customer_policy_id int,
renewal_date date,
new_expiry date,
status varchar(15),
foreign key (customer_policy_id)references customer_policy(customer_policy_id));
insert into renewal(renewal_id,customer_policy_id, renewal_date,new_expiry,status )
values
(1,1,'2026-12-20','2040-12-10','renewed'),
(2,2,'2025-10-17','2045-12-18','renewed'),
(3,3,'2014-12-14','2043-10-13','renwed'),
(4,4,'2025-05-20','2026-05-20','expired'),
(5,5,'2030-05-01','2035-05-01','Renewed'),
(6,6,'2026-06-01','2027-06-01','Expired'),
(7,7,'2026-07-01','2027-07-01','Renewed'),
(8,8,'2050-08-01','2075-08-01','Renewed'),
(9,9,'2026-09-01','2027-09-01','Pending'),
(10,10,'2035-10-01','2045-10-01','Renewed');

-- create table employee
create table employee(
employee_id int primary key,
employee_name varchar(15),
designation varchar(25),
branch_id int,
phone varchar(10),
foreign key(branch_id)references branch(branch_id));
INSERT INTO Employee VALUES
(101,'Sathish','Manager',1,'9876530001'),
(102,'Kavitha','Executive',2,'9876530002'),
(103,'Ravi','Officer',3,'9876530003'),
(104,'Anitha','Manager',4,'9876530004'),
(105,'Manoj','Executive',5,'9876530005'),
(106,'Deepa','Officer',6,'9876530006'),
(107,'Prakash','Executive',7,'9876530007'),
(108,'Hari','Manager',8,'9876530008'),
(109,'Siva','Officer',9,'9876530009'),
(110,'Swathi','Executive',10,'9876530010');

-- create table feedback
create table feedback(
feedback_id int primary key,
customer_id int,
rating int,
comments varchar(25),
feedback_date date,
foreign key (customer_id) references customer(customer_id));
INSERT INTO Feedback VALUES
(1,101,5,'Excellent Service','2025-01-15'),
(2,102,4,'Good Support','2025-02-16'),
(3,103,3,'Average','2025-03-17'),
(4,104,5,'Very Good','2025-04-18'),
(5,105,4,'Satisfied','2025-05-19'),
(6,106,5,'Fast Claim','2025-06-20'),
(7,107,2,'Need Improvement','2025-07-21'),
(8,108,5,'Excellent','2025-08-22'),
(9,109,4,'Good Experience','2025-09-23'),
(10,110,5,'Highly Recommended','2025-10-24');


create database insurance;
use insurance;
-- Q1. use by create,alter,rename,insert,update
 
 select*from customer_details;
 alter table customer_details
 rename column address to city;
 rename table customer to customer_details;
 alter table customer_details;
 insert into customer_details(customer_id,customer_name,dob,gender,phone,email,city)
 values(112,'parimala','1990-10-15','female',8934652378,'parimala@gmail.com','kanyakumari');
 update customer_details set customer_name='rajan' where customer_id=104;
 select*from insurance_policy;
 
-- Q2.Display customer and insurance policy details using CROSS JOIN with a 
--  subquery that filters policies with coverage_amount > 50000, orders by policy_term in ascending order,
--  and returns 5 records after skipping the first record using LIMIT and OFFSET.

select c.customer_id,c.customer_name,p.policy_name,p.policy_type,p.coverage_amount
from customer_details c cross join
(select policy_name ,policy_type,coverage_amount,policy_id,policy_term
from insurance_policy
where coverage_amount >50000
order by policy_term asc
limit 5 offset 1)p;

-- Q3.Display the category ID, category name, branch name, and city using an INNER JOIN.

SELECT p.category_id,
p.category_name,
b.branch_name,
b.city
from policy_category p
inner join branch b 
on p.category_id=b.branch_id;
;
-- Q4.Display the customer policy ID, agent ID, count of issue dates, and status 
-- (in uppercase) using an INNER JOIN, with the required conditions, sorting, and limit.

select cp.customer_policy_id,cp.agent_id,
count(cp.issue_date),
upper(cp.status)
from customer_policy cp
inner join customer_details cd
on cp.customer_id=cd.customer_id
where cp.customer_policy_id <7 or  cp.agent_id>105
group by cp.customer_policy_id,cp.agent_id
order by cp.customer_policy_id desc
limit 4;

-- Q5.Write a SQL query to display customer_policy_id, nominee_name, and relationship for
-- nominees whose relationship is 'sister' or 'appa' using a LEFT OUTER JOIN.

select cp.customer_policy_id,n.nominee_name,n.relationship 
from customer_policy cp
left outer join nominee n
on cp.customer_policy_id=n.customer_policy_id
where relationship in('sister','appa');
(select*from nominee
where customer_policy_id in
(select customer_policy_id
from customer_policy))
order by nominee_name asc;

-- Q6.Write an SQL query to display customer policy details where the payment mode is 'card', the amount is greater than or
-- equal to 20,000, and the nominee relationship is 'Father'.
SELECT
    cp.customer_policy_id,
    n.nominee_name,
    n.relationship,
    pp.payment_date,
    pp.amount,
    pp.payment_mode
FROM customer_policy cp
INNER JOIN nominee n
    ON cp.customer_policy_id = n.customer_policy_id
INNER JOIN premium_payment pp
    ON cp.customer_policy_id = pp.customer_policy_id
WHERE pp.payment_mode = 'card'
or pp.amount >= 20000
and n.relationship = 'Father';

-- Q7.Write an SQL query to display the claim ID, claim date, the length of the claim amount, claim status, 
-- and customer policy ID for all claims whose claim amount is between 20,000 and 40,000."

SELECT c.claim_id, c.claim_date, length(c.claim_amount) as total, c.claim_status, cp.customer_policy_id
FROM claim c
JOIN customer_policy cp
ON c.customer_policy_id = cp.customer_policy_id
where claim_amount  between 20000 and 40000
group by c.claim_id, c.claim_date, c.claim_status, cp.customer_policy_id;

-- Q7.Write a single SQL query using UNION ALL to retrieve records from the insurance table that match the following multiple conditions: find documents named 'medical report', filter records uploaded in the year 2025, search for document
-- names ending with 'bill', and finally display all results sorted by their upload date.

SELECT 'Specific Document' AS Query_Type, document_id, claim_id, document_name, upload_date FROM claim_document  WHERE document_name = 'medical report'
UNION ALL
SELECT 'Year 2025 Data', document_id, claim_id, document_name, upload_date FROM claim_document WHERE upload_date LIKE '2025%'
UNION ALL
SELECT 'Ends with Bill', document_id, claim_id, document_name, upload_date FROM claim_document WHERE document_name LIKE '%bill'
UNION ALL
SELECT 'Sorted by Date', document_id, claim_id, document_name, upload_date FROM claim_document  ORDER BY upload_date DESC;


-- Q8.Write a single SQL query to retrieve all columns from the 'renewal' table that match at least one of the following criteria: the renewal_id is 5,
-- the renewal_date is exactly '2025-12-15', or the status ends with the letter 'r'.

select*from renewal
where renewal_id>5
or renewal_date <2025-05-20
or status like "e%";

-- Q9.Display the employee ID, employee name, and designation from the employee table

select*from employee;
SELECT 
    employee_id, 
    employee_name, 
    designation
FROM employee e
WHERE 
    e.designation IN ('Manager', 'Executive')
    OR employee_id>5
    OR  branch_id>3
    ORDER by employee_id DESC;
    
-- Q10.Write an SQL query to select all feedback from 2025 where the rating is over 4 or under 3,
-- the customer ID is not 101, comments do not contain 'Satisfied', sorted by feedback ID.


 SELECT feedback_id,sum(customer_id) as total,rating,upper(comments),feedback_date FROM feedback 
WHERE (rating >= 4 OR rating < 3)
  AND customer_id >105
  or feedback_date BETWEEN '2025-01-01' AND '2025-12-31'
  AND comments LIKE '%Service%'
  group by feedback_id,rating,feedback_date ;

-- Q11. Write an SQL query to show grouped document details 
-- filtered by specific names, dates, and client IDs, sorted by newest upload date

SELECT  document_id,max(claim_id),upper(document_name),upload_date
FROM claim_document
WHERE (document_name LIKE '%report%' OR document_name LIKE '%project%')
  or upload_date >'2025-02-01'
  AND claim_id IN (1, 5, 11)
group by document_id,upload_date
ORDER BY upload_date ASC;

-- Q12.Write an SQL query joining hospital_garage and insurance_policy on provider and
-- policy ID to list Chennai/Vellore hospitals with valid phone numbers, sorted by name.

SELECT *FROM hospital_garage h
join insurance_policy i on h.provider_id=i.policy_id
WHERE h.provider_type = 'hospital'
and h.phone is not null
AND h.city IN ('chennai', 'vellore')
AND h.provider_name LIKE '%Hospital%'
ORDER BY h.provider_name ASC;

-- Q13.Create a stored procedure that filters 
-- policies by customer ID and status, displaying calculated duration sorted by newest date.

DELIMITER $$

CREATE PROCEDURE GetActivePolicyReports(
    IN input_customer_id INT,
    IN input_status VARCHAR(20)
)
BEGIN
    IF input_customer_id IS NOT NULL AND input_status IS NOT NULL THEN
        
			SELECT 
            customer_policy_id,
            customer_id,
            policy_id,
            agent_id,
            issue_date,
            expiry_date,
            status,
            DATEDIFF(expiry_date, issue_date) AS total_policy_days
        FROM customer_policy
        WHERE customer_id = input_customer_id
          AND status = input_status
        ORDER BY issue_date DESC;
        
    END IF;
END $$

DELIMITER ;
call GetActivePolicyReports(101,'active');

-- Q14.Write an SQL query joining customer_policy and agent to list names and
-- Gmail addresses for agents with an ID over 501, sorted by ID from highest to lowest.

SELECT  a.agent_name, a.email, a.agent_id
FROM customer_policy cp
JOIN agent a ON cp.agent_id = a.agent_id
WHERE a.agent_id> 105
  AND a.email LIKE '%@gmail.com'
ORDER BY a.agent_id DESC;

-- Q15. Write an SQL query to select policy details and display the calculated commission using 
-- the GetDetailedCommission function for each row in the insurance_policy table

delimiter $$
CREATE FUNCTION GetDetailedCommission(
    policy_type VARCHAR(50),
    premium_amount INT
) 
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE final_commission DECIMAL(10,2);
    
    IF policy_type = 'life' THEN
        SET final_commission = premium_amount* 0.15;
        
    ELSeIF policy_type = 'vehicle' THEN
        SET final_commission = premium_amount* 0.10;
        
    ELSE
        SET final_commission = premium_amount * 0.05;
    END IF;
    
    RETURN final_commission;
END $$

DELIMITER ;
SELECT 
    policy_id, 
    policy_name, 
    policy_type, 
    premium_amount, 
    GetDetailedCommission(policy_type, premium_amount) AS agent_payout
FROM insurance_policy;

-- Q16.Write an SQL query to count nominees by relationship for specific relations or phone prefixes, sorted by highest count.

SELECT relationship,count(*) as total
FROM nominee 
WHERE relationship IN ('sister', 'mother')
  OR (phone LIKE '91%' OR phone LIKE '98%')
 group by relationship
  ORDER BY total ASC;

-- Q17.Write a BEFORE INSERT trigger to allow only 'hospital' or 'garage' as provider_type in the hospital_garage table.


DELIMITER $$

CREATE TRIGGER trg_claim_amount
BEFORE INSERT ON claim
FOR EACH ROW
BEGIN
    IF NEW.claim_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Claim amount must be greater than zero';
    END IF;
END$$

DELIMITER ;

-- Q18.Write an SQL query to verify that the AFTER INSERT trigger on the customer_policy table is
-- working correctly by checking the data inserted into the log table.


CREATE TABLE customer_policy_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_policy_id INT,
    status VARCHAR(20),
    log_date DATETIME
);
delimiter $$
CREATE TRIGGER trg_customer_policy_log
AFTER INSERT ON customer_policy
FOR EACH ROW
BEGIN
    INSERT INTO customer_policy_log
    (customer_policy_id, status, log_date)
    VALUES
    (NEW.customer_policy_id, NEW.status, NOW());
END$$

DELIMITER ;
SELECT * FROM customer_policy_log;
INSERT INTO customer_policy
(customer_policy_id, customer_id, policy_id, agent_id, issue_date, expiry_date, status)
VALUES
(11, 106, 106, 106, '2025-07-03', '2028-07-03', 'active');
SELECT * FROM customer_policy_log;

--  Q19.Write an SQL query to create an AFTER UPDATE trigger on the customer_policy table to store the updated policy 
-- status and details into a log table whenever any record is modified.

select*from customer_details
DELIMITER $$

CREATE TRIGGER trg_customer_policy_update
AFTER UPDATE ON customer_policy
FOR EACH ROW
BEGIN
    INSERT INTO customer_policy_log
    (customer_policy_id, status, log_date)
    VALUES
    (NEW.customer_policy_id, NEW.status, NOW());
END$$

DELIMITER ;
UPDATE customer_policy
SET status = 'expired'
WHERE customer_policy_id = 11;
SELECT * FROM customer_policy_log;

-- Q20.Write an SQL transaction using SAVEPOINT, ROLLBACK, and COMMIT to perform updates on the customer_policy table and demonstrate how to partially undo changes using savepoints.

select*from customer_policy;
START TRANSACTION;

SAVEPOINT sp1;

UPDATE customer_policy
SET status = 'expired'
WHERE customer_policy_id = 11;

SAVEPOINT sp2;

UPDATE customer_policy
SET status = 'active'
WHERE customer_policy_id = 10;

ROLLBACK TO sp2;

COMMIT;
