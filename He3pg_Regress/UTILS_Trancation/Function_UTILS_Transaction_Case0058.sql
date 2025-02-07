-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 58：在事务中创建表空间并提交
-- 预备：创建目录
-- 预期：成功（表空间创建后提交，表空间存在）
BEGIN;
CREATE TABLESPACE ts_comm_test LOCATION '/path/to/tablespace';
COMMIT;
-- 预期：成功（表空间存在）
SELECT * FROM pg_tablespace WHERE spcname = 'ts_comm_test';