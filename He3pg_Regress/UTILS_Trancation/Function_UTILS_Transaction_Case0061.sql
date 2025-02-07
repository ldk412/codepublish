-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 61：在事务中删除表空间并提交
-- 预备：创建表空间
CREATE TABLESPACE ts_comm_test LOCATION '/path/to/tablespace';
-- 预期：成功（表空间删除后提交，表空间不存在）
BEGIN;
DROP TABLESPACE ts_comm_test;
COMMIT;
-- 预期：失败（表空间不存在）
SELECT * FROM pg_tablespace WHERE spcname = 'ts_comm_test';