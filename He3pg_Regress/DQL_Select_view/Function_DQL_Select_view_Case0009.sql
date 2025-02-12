-- @testpoint: Regress, Function, DQL_Select_view, 修改视图的安全屏障属性，再次切换用户并执行准备好的查询
-- @owner: sunhuiying 

-- 清理环境
DROP ROLE IF EXISTS regress_alice;
DROP FUNCTION IF EXISTS f_leak(text);
DROP TABLE IF EXISTS customer, credit_card, credit_usage;
DROP VIEW IF EXISTS my_property_normal, my_property_secure, my_credit_card_normal, my_credit_card_secure, my_credit_card_usage_normal, my_credit_card_usage_secure;

-- 创建角色、函数、表和视图
CREATE ROLE regress_alice;
CREATE FUNCTION f_leak(text) RETURNS bool LANGUAGE 'plpgsql' COST 0.0000001 AS $$
BEGIN
    RAISE NOTICE 'f_leak => %', $1;
    RETURN true;
END
$$;

CREATE TABLE customer (cid int primary key, name text not null, tel text, passwd text);
CREATE TABLE credit_card (cid int references customer(cid), cnum text, climit int);
CREATE TABLE credit_usage (cid int references customer(cid), ymd date, usage int);

CREATE VIEW my_property_normal AS SELECT * FROM customer WHERE name = current_user;
CREATE VIEW my_property_secure WITH (security_barrier) AS SELECT * FROM customer WHERE name = current_user;

-- 授予权限
GRANT SELECT ON my_property_normal TO public;
GRANT SELECT ON my_property_secure TO public;

-- 修改视图的安全屏障属性
RESET SESSION AUTHORIZATION;
ALTER VIEW my_property_normal SET (security_barrier=true);
ALTER VIEW my_property_secure SET (security_barrier=false);

-- 切换用户
SET SESSION AUTHORIZATION regress_alice;

-- 准备查询
PREPARE pp1 AS SELECT * FROM my_property_normal WHERE f_leak(passwd);
PREPARE pp2 AS SELECT * FROM my_property_secure WHERE f_leak(passwd);

-- 执行查询
EXECUTE pp1;
EXECUTE pp2;

-- 验证执行成功
SELECT * FROM pg_prepared_statements;

-- 清理环境
RESET SESSION AUTHORIZATION;
DROP VIEW my_property_secure;
DROP VIEW my_property_normal;
DROP TABLE credit_usage;
DROP TABLE credit_card;
DROP TABLE customer;
DROP FUNCTION f_leak(text);
DROP ROLE regress_alice;