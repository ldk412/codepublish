-- @testpoint: Regress, Function, DDL_pg_lsn
-- @owner:jiamin

-- 测试减法操作符,成功  -1
select '0/16AE7F7'::pg_lsn - '0/16AE7F8'::pg_lsn;