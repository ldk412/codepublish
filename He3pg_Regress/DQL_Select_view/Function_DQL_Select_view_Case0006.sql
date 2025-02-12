-- @testpoint: Regress, Function, DQL_Select_view, 修改视图的安全屏障属性，创建表、视图、角色和函数
-- @owner: sunhuiying 


-- 清理环境
DROP ROLE IF EXISTS regress_alice;
DROP FUNCTION IF EXISTS f_leak(text);
DROP TABLE IF EXISTS customer, credit_card, credit_usage;
DROP VIEW IF EXISTS my_property_normal, my_property_secure, my_credit_card_normal, my_credit_card_secure, my_credit_card_usage_normal, my_credit_card_usage_secure;

-- 创建角色
CREATE ROLE regress_alice;

-- 创建函数
CREATE FUNCTION f_leak(text)
    RETURNS bool LANGUAGE 'plpgsql' COST 0.0000001
AS $$
BEGIN
    RAISE NOTICE 'f_leak => %', $1;
    RETURN true;
END
$$;

-- 创建表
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

-- 创建视图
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

-- 授予权限
GRANT SELECT ON my_property_normal TO public;
GRANT SELECT ON my_property_secure TO public;
GRANT SELECT ON my_credit_card_normal TO public;
GRANT SELECT ON my_credit_card_secure TO public;
GRANT SELECT ON my_credit_card_usage_normal TO public;
GRANT SELECT ON my_credit_card_usage_secure TO public;

-- 验证创建成功
SELECT * FROM pg_roles WHERE rolname = 'regress_alice';
SELECT * FROM pg_proc WHERE proname = 'f_leak';
SELECT * FROM pg_tables WHERE tablename IN ('customer', 'credit_card', 'credit_usage');
SELECT * FROM pg_views WHERE viewname IN ('my_property_normal', 'my_property_secure', 'my_credit_card_normal', 'my_credit_card_secure', 'my_credit_card_usage_normal', 'my_credit_card_usage_secure');

-- 清理环境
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