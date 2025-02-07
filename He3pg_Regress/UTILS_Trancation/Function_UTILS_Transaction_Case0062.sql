-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 62：在事务中删除表空间并回滚
-- 预备：创建表空间
CREATE TABLESPACE ts_comm_test LOCATION '/path/to/tablespace';
-- 预期：成功（表空间删除后回滚，表空间仍然存在）
BEGIN;
DROP TABLESPACE ts_comm_test;
ROLLBACK;
-- 预期：成功（表空间仍然存在）
SELECT * FROM pg_tablespace WHERE spcname = 'ts_comm_test';