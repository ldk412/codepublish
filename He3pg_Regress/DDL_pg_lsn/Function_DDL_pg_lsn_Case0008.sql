-- @testpoint: Regress, Function, DDL_pg_lsn
-- @owner:jiamin
-- 测试 pg_lsn 类型的操作符，成功
-- 测试等号操作符
select '0/16AE7F8' = '0/16AE7F8'::pg_lsn;