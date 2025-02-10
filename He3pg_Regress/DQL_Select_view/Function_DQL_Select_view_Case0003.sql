-- @testpoint: Regress, Function, DQL_Select_view, 授予权限
-- @owner: sunhuiying 


--step1：创建表和视图；expect：成功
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

--step2：授予权限；expect：成功
GRANT SELECT ON my_property_normal TO public;
GRANT SELECT ON my_property_secure TO public;
GRANT SELECT ON my_credit_card_normal TO public;
GRANT SELECT ON my_credit_card_secure TO public;
GRANT SELECT ON my_credit_card_usage_normal TO public;
GRANT SELECT ON my_credit_card_usage_secure TO public;

-- expect：授予权限成功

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