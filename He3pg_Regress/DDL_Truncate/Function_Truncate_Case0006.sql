-- @testpoint: Regress, Function, Truncate
-- @owner: zhangtao 
sql复制
-- 用例描述：测试ON TRUNCATE触发器
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE truncc (a serial PRIMARY KEY);

-- 创建表和触发器日志表，成功
CREATE TABLE trunc_trigger_test (f1 int, f2 text, f3 text);
CREATE TABLE trunc_trigger_log (tgop text, tglevel text, tgwhen text,
        tgargv text, tgtable name, rowcount bigint);

-- 创建触发器函数，成功
CREATE FUNCTION trunctrigger() RETURNS trigger as $$
declare c bigint;
begin
    execute 'select count(*) from ' || quote_ident(tg_table_name) into c;
    insert into trunc_trigger_log values
      (TG_OP, TG_LEVEL, TG_WHEN, TG_ARGV[0], tg_table_name, c);
    return null;
end;
$$ LANGUAGE plpgsql;

-- 插入数据以验证触发器，成功
INSERT INTO trunc_trigger_test VALUES(1, 'foo', 'bar'), (2, 'baz', 'quux');

-- 创建BEFORE TRUNCATE触发器，成功
CREATE TRIGGER t
BEFORE TRUNCATE ON trunc_trigger_test
FOR EACH STATEMENT
EXECUTE PROCEDURE trunctrigger('before trigger truncate');

-- 查询表数据和触发器日志，成功
SELECT count(*) as "Row count in test table" FROM trunc_trigger_test;
SELECT * FROM trunc_trigger_log;

-- 执行TRUNCATE操作，成功
TRUNCATE trunc_trigger_test;

-- 查询表数据和触发器日志，成功
SELECT count(*) as "Row count in test table" FROM trunc_trigger_test;
SELECT * FROM trunc_trigger_log;

-- 删除触发器，成功
DROP TRIGGER t ON trunc_trigger_test;

-- 清空触发器日志表，成功
truncate trunc_trigger_log;

-- 插入数据以验证触发器，成功
INSERT INTO trunc_trigger_test VALUES(1, 'foo', 'bar'), (2, 'baz', 'quux');

-- 创建AFTER TRUNCATE触发器，成功
CREATE TRIGGER tt
AFTER TRUNCATE ON trunc_trigger_test
FOR EACH STATEMENT
EXECUTE PROCEDURE trunctrigger('after trigger truncate');

-- 查询表数据和触发器日志，成功
SELECT count(*) as "Row count in test table" FROM trunc_trigger_test;
SELECT * FROM trunc_trigger_log;

-- 执行TRUNCATE操作，成功
TRUNCATE trunc_trigger_test;

-- 查询表数据和触发器日志，成功
SELECT count(*) as "Row count in test table" FROM trunc_trigger_test;
SELECT * FROM trunc_trigger_log;

-- 删除表和触发器函数，成功
DROP TABLE trunc_trigger_test;

-- 清理环境
drop table trunc_trigger_log;
drop table truncc;
drop function trunctrigger;


