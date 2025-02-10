-- @testpoint: Regress, Function, DQL_Select_view, 修改视图的安全屏障属性
-- @owner: sunhuiying 


--step1：创建表、视图、角色和函数；expect：成功
CREATE ROLE regress_alice;

CREATE FUNCTION f_leak(text)
RETURNS bool LANGUAGE 'plpgsql' COST 0.0000001
AS $$
BEGIN
    RAISE NOTICE 'f_leak => %', $1;
    RETURN true;
END
$$;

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

GRANT SELECT ON my_property_normal TO public;
GRANT SELECT ON my_property_secure TO public;
GRANT SELECT ON my_credit_card_normal TO public;
GRANT SELECT ON my_credit_card_secure TO public;
GRANT SELECT ON my_credit_card_usage_normal TO public;
GRANT SELECT ON my_credit_card_usage_secure TO public;

--step2：切换用户；expect：成功
SET SESSION AUTHORIZATION regress_alice;

--step3：执行准备好的查询；expect：成功
PREPARE p1 AS SELECT * FROM my_property_normal WHERE f_leak(passwd);
PREPARE p2 AS SELECT * FROM my_property_secure WHERE f_leak(passwd);
EXECUTE p1;
EXECUTE p2;

--step4：修改视图的安全屏障属性；expect：成功
RESET SESSION AUTHORIZATION;
ALTER VIEW my_property_normal SET (security_barrier=true);
ALTER VIEW my_property_secure SET (security_barrier=false);

--step5：切换用户；expect：成功
SET SESSION AUTHORIZATION regress_alice;

--step6：执行准备好的查询；expect：成功
EXECUTE p1; -- To be perform as a view with security-barrier
EXECUTE p2; -- To be perform as a view without security-barrier

-- expect：执行准备好的查询成功

--step7：清理环境；expect：成功
RESET SESSION AUTHORIZATION;
DROP VIEW my_credit_card_usage_secure;
DROP VIEW my_credit_card_usage_normal;
DROP VIEW my_credit_card_secure;
DROP VIEW my_credit_card_normal;
DROP VIEW my_property_secure;
DROP VIEW my_property_normal;
DROP TABLE credit_usage;
DROP TABLE credit_card;
DROP TABLE customer;
DROP FUNCTION f_leak(text);
DROP ROLE regress_alice;