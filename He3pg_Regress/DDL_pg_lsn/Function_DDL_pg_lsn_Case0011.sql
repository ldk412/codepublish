-- @testpoint: Regress, Function, DDL_pg_lsn
-- @owner:jiamin

-- 测试大于操作符,成功
select '0/16AE7F8' > pg_lsn '0/16AE7F7';