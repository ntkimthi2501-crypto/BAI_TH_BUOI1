-- ========================
-- SQL*PLUS COMMAND
-- ========================

SHOW USER;



-- ========================
-- CREATE TABLE
-- ========================

CREATE TABLE s_region (
    id NUMBER(7) PRIMARY KEY,
    name VARCHAR2(50)
);

CREATE TABLE s_title (
    title VARCHAR2(50) PRIMARY KEY
);

CREATE TABLE s_dept (
    id NUMBER(7) PRIMARY KEY,
    name VARCHAR2(50),
    region_id NUMBER(7),
    FOREIGN KEY (region_id) REFERENCES s_region(id)
);

CREATE TABLE s_emp (
    id NUMBER(7) PRIMARY KEY,
    last_name VARCHAR2(25),
    first_name VARCHAR2(25),
    userid VARCHAR2(10),
    start_date DATE,
    comments VARCHAR2(200),
    manager_id NUMBER(7),
    title VARCHAR2(50),
    dept_id NUMBER(7),
    salary NUMBER(10,2),
    commission_pct NUMBER(5,2),
    FOREIGN KEY (dept_id) REFERENCES s_dept(id),
    FOREIGN KEY (title) REFERENCES s_title(title)
);

CREATE TABLE s_customer (
    id NUMBER(7) PRIMARY KEY,
    name VARCHAR2(100),
    phone VARCHAR2(20),
    address VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50),
    zip_code VARCHAR2(10),
    credit_rating VARCHAR2(10),
    sales_rep_id NUMBER(7),
    region_id NUMBER(7),
    comments VARCHAR2(200),
    FOREIGN KEY (region_id) REFERENCES s_region(id)
);

CREATE TABLE s_warehouse (
    id NUMBER(7) PRIMARY KEY,
    region_id NUMBER(7),
    address VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50),
    zip_code VARCHAR2(10),
    phone VARCHAR2(20),
    manager_id NUMBER(7),
    FOREIGN KEY (region_id) REFERENCES s_region(id)
);

CREATE TABLE s_image (
    id NUMBER(7) PRIMARY KEY,
    format VARCHAR2(20),
    use_filename CHAR(1),
    filename VARCHAR2(100),
    image BLOB
);

CREATE TABLE s_longtext (
    id NUMBER(7) PRIMARY KEY,
    use_filename CHAR(1),
    filename VARCHAR2(100),
    text CLOB
);

CREATE TABLE s_product (
    id NUMBER(7) PRIMARY KEY,
    name VARCHAR2(100),
    short_desc VARCHAR2(200),
    longtext_id NUMBER(7),
    image_id NUMBER(7),
    suggested_whlsl_price NUMBER(10,2),
    whlsl_units NUMBER(7),
    FOREIGN KEY (longtext_id) REFERENCES s_longtext(id),
    FOREIGN KEY (image_id) REFERENCES s_image(id)
);

CREATE TABLE s_ord (
    id NUMBER(7) PRIMARY KEY,
    customer_id NUMBER(7),
    date_ordered DATE,
    date_shipped DATE,
    sales_rep_id NUMBER(7),
    total NUMBER(10,2),
    payment_type VARCHAR2(20),
    order_filled CHAR(1),
    FOREIGN KEY (customer_id) REFERENCES s_customer(id)
);

CREATE TABLE s_item (
    ord_id NUMBER(7),
    item_id NUMBER(7),
    product_id NUMBER(7),
    price NUMBER(10,2),
    quantity NUMBER(7),
    quantity_shipped NUMBER(7),
    PRIMARY KEY (ord_id, item_id),
    FOREIGN KEY (ord_id) REFERENCES s_ord(id),
    FOREIGN KEY (product_id) REFERENCES s_product(id)
);

CREATE TABLE s_inventory (
    product_id NUMBER(7),
    warehouse_id NUMBER(7),
    amount_in_stock NUMBER(7),
    reorder_point NUMBER(7),
    max_in_stock NUMBER(7),
    out_of_stock_explanation VARCHAR2(200),
    restock_date DATE,
    PRIMARY KEY (product_id, warehouse_id),
    FOREIGN KEY (product_id) REFERENCES s_product(id),
    FOREIGN KEY (warehouse_id) REFERENCES s_warehouse(id)
);

-- ========================
-- DESC (YÊU CẦU THẦY)
-- ========================

DESC s_customer;
DESC s_emp;
DESC s_product;

-- ========================
-- INSERT DATA
-- ========================

INSERT INTO s_region VALUES (1,'Asia');
INSERT INTO s_region VALUES (2,'Europe');
INSERT INTO s_region VALUES (3,'America');

INSERT INTO s_title VALUES ('Manager');
INSERT INTO s_title VALUES ('Sales Rep');
INSERT INTO s_title VALUES ('Clerk');

INSERT INTO s_dept VALUES (10,'HR',1);
INSERT INTO s_dept VALUES (20,'Sales',1);
INSERT INTO s_dept VALUES (30,'IT',2);

INSERT INTO s_emp VALUES (101,'Nguyen','An','AN01',DATE '1990-05-20',NULL,NULL,'Manager',10,3000,NULL);
INSERT INTO s_emp VALUES (102,'Tran','Binh','BINH02',DATE '1991-06-15',NULL,101,'Sales Rep',20,1500,0.1);
INSERT INTO s_emp VALUES (103,'Le','Cuong','CUONG03',DATE '1992-07-10',NULL,101,'Clerk',30,1200,NULL);
INSERT INTO s_emp VALUES (104,'Pham','Lan','LAN04',DATE '1991-03-10',NULL,101,'Clerk',10,1300,NULL);

-- 20 quốc gia
INSERT INTO s_customer VALUES (1,'KH Vietnam','0123','HCM','HCM','', 'Vietnam','70000','A',102,1,NULL);
INSERT INTO s_customer VALUES (2,'KH Thailand','0123','Bangkok','Bangkok','', 'Thailand','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (3,'KH Japan','0123','Tokyo','Tokyo','', 'Japan','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (4,'KH Korea','0123','Seoul','Seoul','', 'Korea','10000','B',102,1,NULL);
INSERT INTO s_customer VALUES (5,'KH China','0123','Beijing','Beijing','', 'China','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (6,'KH USA','0123','NY','NY','', 'USA','10000','A',102,3,NULL);
INSERT INTO s_customer VALUES (7,'KH UK','0123','London','London','', 'UK','10000','B',102,2,NULL);
INSERT INTO s_customer VALUES (8,'KH France','0123','Paris','Paris','', 'France','10000','A',102,2,NULL);
INSERT INTO s_customer VALUES (9,'KH Germany','0123','Berlin','Berlin','', 'Germany','10000','A',102,2,NULL);
INSERT INTO s_customer VALUES (10,'KH Italy','0123','Rome','Rome','', 'Italy','10000','A',102,2,NULL);
INSERT INTO s_customer VALUES (11,'KH Spain','0123','Madrid','Madrid','', 'Spain','10000','A',102,2,NULL);
INSERT INTO s_customer VALUES (12,'KH Canada','0123','Toronto','Toronto','', 'Canada','10000','A',102,3,NULL);
INSERT INTO s_customer VALUES (13,'KH Brazil','0123','Rio','Rio','', 'Brazil','10000','B',102,3,NULL);
INSERT INTO s_customer VALUES (14,'KH India','0123','Delhi','Delhi','', 'India','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (15,'KH Australia','0123','Sydney','Sydney','', 'Australia','10000','A',102,3,NULL);
INSERT INTO s_customer VALUES (16,'KH Russia','0123','Moscow','Moscow','', 'Russia','10000','B',102,2,NULL);
INSERT INTO s_customer VALUES (17,'KH Mexico','0123','Mexico City','Mexico City','', 'Mexico','10000','A',102,3,NULL);
INSERT INTO s_customer VALUES (18,'KH Indonesia','0123','Jakarta','Jakarta','', 'Indonesia','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (19,'KH Malaysia','0123','KL','KL','', 'Malaysia','10000','A',102,1,NULL);
INSERT INTO s_customer VALUES (20,'KH Singapore','0123','Singapore','Singapore','', 'Singapore','10000','A',102,1,NULL);

INSERT INTO s_image VALUES (1,'jpg','Y','bike.jpg',NULL);
INSERT INTO s_image VALUES (2,'png','Y','ski.png',NULL);

INSERT INTO s_longtext VALUES (1,'Y','desc1.txt','High quality bicycle');
INSERT INTO s_longtext VALUES (2,'Y','desc2.txt','Professional ski equipment');

INSERT INTO s_product VALUES (201,'Pro Bike','bicycle for sport',1,1,500,10);
INSERT INTO s_product VALUES (202,'Pro Ski','ski equipment',2,2,800,5);

INSERT INTO s_ord VALUES (101,1,DATE '2024-01-01',DATE '2024-01-05',102,150000,'CASH','Y');
INSERT INTO s_ord VALUES (102,2,DATE '2024-02-01',DATE '2024-02-03',102,90000,'CARD','Y');

INSERT INTO s_item VALUES (101,1,201,500,2,2);
INSERT INTO s_item VALUES (101,2,202,800,1,1);

INSERT INTO s_warehouse VALUES (1,1,'HCM WH','HCM','','Vietnam','70000','0123',101);

INSERT INTO s_inventory VALUES (201,1,50,10,100,NULL,DATE '2024-04-01');

COMMIT;

-- ========================
-- TEST
-- ========================

-- BÀI 2
SELECT name AS "Ten khach hang", id AS "Ma khach hang"
FROM s_customer ORDER BY id DESC;

SELECT first_name || ' ' || last_name AS "Employees", dept_id
FROM s_emp WHERE dept_id IN (10,50) ORDER BY first_name;

SELECT last_name, first_name
FROM s_emp WHERE UPPER(first_name) LIKE '%S%' OR UPPER(last_name) LIKE '%S%';

SELECT userid, start_date
FROM s_emp
WHERE start_date BETWEEN TO_DATE('14/05/1990','DD/MM/YYYY')
AND TO_DATE('26/05/1991','DD/MM/YYYY');

SELECT last_name, salary
FROM s_emp WHERE salary BETWEEN 1000 AND 2000;

SELECT last_name || ' ' || first_name AS "Employee Name",
salary AS "Monthly Salary"
FROM s_emp
WHERE dept_id IN (10,20,30) AND salary > 1350;

SELECT last_name, start_date
FROM s_emp
WHERE start_date BETWEEN TO_DATE('01/01/1991','DD/MM/YYYY')
AND TO_DATE('31/12/1991','DD/MM/YYYY');

SELECT short_desc 
FROM s_product;

SELECT last_name || ' ' || first_name || ' (' || title || ')' 
FROM s_emp;

-- =========================
-- BÀI 3: CÁC HÀM TRONG SQL
-- =========================

-- Câu 1
SELECT id,
       last_name || ' ' || first_name AS name,
       salary,
       ROUND(salary * 1.15, 2) AS increased_salary
FROM s_emp;

-- Câu 2
SELECT last_name || ' ' || first_name AS name,
       start_date,
       TO_CHAR(
           NEXT_DAY(ADD_MONTHS(start_date, 6), 'MONDAY'),
           'Ddspth "of" Month YYYY'
       ) AS review_date
FROM s_emp;

-- Câu 3
SELECT name
FROM s_product
WHERE LOWER(name) LIKE '%ski%';

-- Câu 4
SELECT last_name,
       ROUND(MONTHS_BETWEEN(SYSDATE, start_date)) AS months_worked
FROM s_emp
ORDER BY months_worked;

-- Câu 5
SELECT COUNT(DISTINCT manager_id) AS total_managers
FROM s_emp
WHERE manager_id IS NOT NULL;

-- Câu 6
SELECT MAX(total) AS Highest,
       MIN(total) AS Lowest
FROM s_ord;
-- Câu 1
SELECT p.name,
       p.id,
       i.quantity AS "ORDERED"
FROM s_item i
JOIN s_product p ON i.product_id = p.id
WHERE i.ord_id = 101;

-- Câu 2
SELECT c.id AS customer_id,
       o.id AS order_id
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
ORDER BY c.id;

-- Câu 3
SELECT o.customer_id,
       i.product_id,
       i.quantity
FROM s_ord o
JOIN s_item i ON o.id = i.ord_id
WHERE o.total > 100000;
-- =========================
-- BÀI 5: GROUP BY
-- =========================

-- Câu 1
SELECT manager_id,
       COUNT(id) AS total_employees
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- Câu 2
SELECT manager_id,
       COUNT(id) AS total_employees
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING COUNT(id) >= 20;

-- Câu 3
SELECT r.id,
       r.name,
       COUNT(d.id) AS total_dept
FROM s_region r
LEFT JOIN s_dept d ON r.id = d.region_id
GROUP BY r.id, r.name;

-- Câu 4
SELECT c.name,
       COUNT(o.id) AS total_orders
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
GROUP BY c.name;

-- Câu 5
SELECT c.name,
       COUNT(o.id) AS total_orders
FROM s_customer c
JOIN s_ord o ON c.id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.id) = (
    SELECT MAX(COUNT(o2.id))
    FROM s_customer c2
    JOIN s_ord o2 ON c2.id = o2.customer_id
    GROUP BY c2.name
);

-- Câu 6
SELECT c.name,
       SUM(o.total) AS total_amount
FROM s_customer c
JOIN s_ord o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total) = (
    SELECT MAX(SUM(o2.total))
    FROM s_customer c2
    JOIN s_ord o2 ON c2.id = o2.customer_id
    GROUP BY c2.name
);

-- =========================
-- BÀI 6: SUBQUERY
-- =========================

-- Câu 1
SELECT last_name, first_name, start_date
FROM s_emp
WHERE dept_id = (
    SELECT dept_id
    FROM s_emp
    WHERE first_name = 'Lan'
);

-- Câu 2
SELECT id, last_name, first_name, userid
FROM s_emp
WHERE salary > (
    SELECT AVG(salary)
    FROM s_emp
);

-- Câu 3
SELECT id, last_name, first_name
FROM s_emp
WHERE salary > (
    SELECT AVG(salary)
    FROM s_emp
)
AND (
    UPPER(first_name) LIKE '%L%' 
    OR UPPER(last_name) LIKE '%L%'
);

-- Câu 4
SELECT name
FROM s_customer
WHERE id NOT IN (
    SELECT customer_id
    FROM s_ord
);