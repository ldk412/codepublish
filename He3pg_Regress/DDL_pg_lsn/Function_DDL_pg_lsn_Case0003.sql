-- @testpoint: Regress, Function, DDL_pg_lsn
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists PG_LSN_TBL;
-- 创建表，成功
create table PG_LSN_TBL (f1 pg_lsn);

-- 插入错误格式数据，预期失败
insert into PG_LSN_TBL values ('G/0');
-- 插入包含非法字符的值，预期失败
-- ERROR: invalid input syntax for type pg_lsn: "G/0"


-- 删除表，成功
DROP TABLE PG_LSN_TBL;