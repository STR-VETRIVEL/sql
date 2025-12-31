-- 1. create database
create database market_management_system;
use market_management_system;

-- 2. create suppliers (formerly trainers)
create table suppliers (
    supplier_id int primary key,
    supplier_name varchar(100),
    contract_term varchar(100), -- experience
    onboarding_date date,
    contact_no varchar(10)
);

-- 3. create membership types (formerly plans)
create table membership_tiers (
    tier_name varchar(20) primary key,
    annual_fee int not null
);

-- 4. create customers (formerly students)
create table customers (
    cust_id int primary key,
    cust_name varchar(100),
    reg_date date,
    tier varchar(20),
    contact_no varchar(10),
    assigned_rep_id int, -- link to supplier or rep
    foreign key (assigned_rep_id) references suppliers(supplier_id),
    foreign key (tier) references membership_tiers(tier_name)
);

-- 5. create inventory (formerly equipment)
create table inventory (
    item_id int auto_increment primary key,
    product_name varchar(100) not null,
    unit_price int
);

-- 6. insert data (updated for 2025 context)
insert into suppliers values 
(1, 'global traders', '3 years', '2023-04-02', '1234567890'),
(2, 'fresh foods co', '2 years', '2023-04-02', '1234567899'),
(3, 'tech logistics', '1 year', '2024-04-02', '1234567898'),
(4, 'prime goods', '5 years', '2021-04-02', '1234567897');

insert into membership_tiers values 
('bronze', 1000), ('silver', 2000), ('gold', 3000), ('platinum', 4000);

insert into customers values 
(1, 'alice smith', '2025-01-02', 'platinum', '0987654321', 1),
(2, 'bob jones', '2025-05-11', 'silver', '0987654322', 3),
(3, 'charlie brown', '2025-06-21', 'gold', '0987654323', 4);

insert into inventory (product_name, unit_price) values 
('commercial fridge', 100000), ('checkout counter', 200000), ('display rack', 50000);

-- 7. queries (joining on foreign keys)

-- join customers and their suppliers
select c.cust_name, s.supplier_name, s.contract_term 
from customers c 
join suppliers s on c.assigned_rep_id = s.supplier_id;

-- join three tables: customer, supplier, and membership tier
select c.cust_name, s.supplier_name, c.tier, m.annual_fee 
from customers c 
join suppliers s on c.assigned_rep_id = s.supplier_id 
join membership_tiers m on c.tier = m.tier_name;

-- aggregation: count customers per supplier
select s.supplier_name, count(c.cust_id) as total_clients 
from suppliers s 
left join customers c on s.supplier_id = c.assigned_rep_id 
group by s.supplier_name;

-- 8. updates and deletes
update suppliers set contract_term = '4 years' where supplier_name = 'global traders';
update inventory set unit_price = 750000 where product_name = 'display rack';
delete from inventory where product_name = 'checkout counter';

-- 9. subqueries
-- find customers in the highest-paying tier
select cust_name from customers 
where tier = (select tier_name from membership_tiers where annual_fee = 4000);

-- find suppliers who currently have no customers assigned
select supplier_name from suppliers 
where supplier_id not in (select distinct assigned_rep_id from customers where assigned_rep_id is not null);
