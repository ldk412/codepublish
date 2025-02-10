-- @testpoint: Regress, Function, DQL_Select_view, 创建表和插入数据
-- @owner: sunhuiying 


--step1：创建表；expect：成功
CREATE TABLE customer (
    cid int primary key,
    name text not null,
    tel text,
    passwd text
);

CREATE TABLE credit_card (
    cid int references customer(cid),
    cnum text,
    climit int
);

CREATE TABLE credit_usage (
    cid int references customer(cid),
    ymd date,
    usage int
);

--step2：插入数据；expect：成功
INSERT INTO customer
VALUES (101, 'regress_alice', '+81-12-3456-7890', 'passwd123'),
       (102, 'regress_bob',   '+01-234-567-8901', 'beafsteak'),
       (103, 'regress_eve',   '+49-8765-43210',   'hamburger');

INSERT INTO credit_card
VALUES (101, '1111-2222-3333-4444', 4000),
       (102, '5555-6666-7777-8888', 3000),
       (103, '9801-2345-6789-0123', 2000);

INSERT INTO credit_usage
VALUES (101, '2011-09-15', 120),
       (101, '2011-10-05', 90),
       (101, '2011-10-18', 110),
       (101, '2011-10-21', 200),
       (101, '2011-11-10', 80),
       (102, '2011-09-22', 300),
       (102, '2011-10-12', 120),
       (102, '2011-10-28', 200),
       (103, '2011-10-15', 480);

-- expect：创建表和插入数据成功

--step3：清理环境；expect：成功
DROP TABLE credit_usage;
DROP TABLE credit_card;
DROP TABLE customer;