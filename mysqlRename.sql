create database bank_db;
use bank_db;

create table clients(
client_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(50) unique,
phone_number varchar(50) unique,
address varchar(100)
);

CREATE TABLE accounts (
account_id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT NOT NULL,
account_number VARCHAR(20) UNIQUE NOT NULL,
account_type VARCHAR(20) NOT NULL,
balance DECIMAL(15,2) DEFAULT 0,

FOREIGN KEY (client_id)
REFERENCES clients(client_id)
);

CREATE TABLE transactions (
account_id INT AUTO_INCREMENT PRIMARY KEY,
transaction_type VARCHAR(20) NOT NULL,
amount DECIMAL(15,2) NOT NULL,

FOREIGN KEY (account_id)
REFERENCES accounts(account_id)
);

CREATE TABLE loans (
loan_id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT NOT NULL,
loan_amount DECIMAL(15,2) NOT NULL,
interest_rate DECIMAL(5,2) NOT NULL,
start_date DATE NOT NULL,
end_date DATE,

FOREIGN KEY (client_id)
REFERENCES clients(client_id)
);

insert into clients (client_id, first_name, last_name, email, phone_number, address)
values
(50469911, "Bat", "Bold", "bati@gmail.mn", "99119911", "Darkhan"),
(51199911, "Oyu", "Nomin", "oyun1@gmail.com", "99373737", "Darkhan"),
(50359911, "Naran", "Delger", "itgel@gmail.com", "88888888", "Darkhan");

insert into accounts (account_id, account_number, account_type, balance)
values
(1, "Acc0001", "Hadgalamj",5900000),
(2, "Acc0002", "Checking",6767000),
(3, "Acc00003", "Credit",12345678);

insert into transactions (account_id, transaction_type, amount)
values
(1, "deposit", 10000),
(1, "withdraw", 550000),
(2, "deposit", 1345678),
(2, "withdraw", 456789),
(3, "deposit", 2345000);

insert into loans (loan_id, client_id, loan_amount, interest_rate, start_date, end_date)
values
(1,56700000,"2025-01-01","2027-01-02"),
(2,12340000,"2025-01-02","2026-10-01"),
(3,3479000,"2025-02-02","2025-10-01");

-- 1.join hiiv -- 

select
c.client_id,
c.first_name,
a.account_number,
t.transaction_type,
t.amount,
t.transaction_date
from clients c
join accounts a on c.client_id = a.client_id
join transaction t on a.account_id = t.account_id;

-- 2.account bolgoni guilgee--
select
a.account_number,
count (t.transaction_id) as transaction_count
from accounts a 
left join transactions t
on a.account_id = t.account_id
group by a.account_number;

-- 3.hamgiin idevhte account-- 

select
a.account_number,
count (t.transaction_id) as transaction_count
from accounts a
join transactions t 
on a.account_id = t.account_id
group by a.account_number
order by transaction_count desc
limit 1;

-- 4.2 deesh guilgee clients--
select 
c.clients_id,
c.first_name,
count (t.transaction_id) as total_transactions
from clients c
join accounts a on c.client_id = a.client_id
join transactions t on a.account_id = t.account_id
group by c.client_id, c.first_name
having count(t.transaction_id) >=2;
