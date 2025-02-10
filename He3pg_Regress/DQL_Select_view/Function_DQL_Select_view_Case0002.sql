-- @testpoint: Regress, Function, DQL_Select_view, 创建视图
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

--step2：创建视图；expect：成功
CREATE VIEW my_property_normal AS
SELECT * FROM customer WHERE name = current_user;

CREATE VIEW my_property_secure WITH (security_barrier) AS
SELECT * FROM customer WHERE name = current_user;

CREATE VIEW my_credit_card_normal AS
SELECT * FROM customer l NATURAL JOIN credit_card r
WHERE l.name = current_user;

CREATE VIEW my_credit_card_secure WITH (security_barrier) AS
SELECT * FROM customer l NATURAL JOIN credit_card r
WHERE l.name = current_user;

CREATE VIEW my_credit_card_usage_normal AS
SELECT * FROM my_credit_card_secure l NATURAL JOIN credit_usage r;

CREATE VIEW my_credit_card_usage_secure WITH (security_barrier) AS
SELECT * FROM my_credit_card_secure l NATURAL JOIN credit_usage r;

-- expect：创建视图成功

--step3：清理环境；expect：成功
DROP VIEW my_credit_card_usage_secure;
DROP VIEW my_credit_card_usage_normal;
DROP VIEW my_credit_card_secure;
DROP VIEW my_credit_card_normal;
DROP VIEW my_property_secure;
DROP VIEW my_property_normal;
DROP TABLE credit_usage;
DROP TABLE credit_card;
DROP TABLE customer;