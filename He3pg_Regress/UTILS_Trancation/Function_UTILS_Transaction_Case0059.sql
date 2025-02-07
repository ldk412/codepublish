-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 59：在事务中创建表空间并回滚
-- 预备：创建目录
-- 预期：成功（表空间创建后回滚，表空间不存在）
BEGIN;
CREATE TABLESPACE ts_comm_test LOCATION '/path/to/tablespace';
ROLLBACK;
-- 预期：失败（表空间不存在）
SELECT * FROM pg_tablespace WHERE spcname = 'ts_comm_test';