-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 60：在只读事务中创建表空间
-- 预备：创建目录
-- 预期：失败（只读事务中不允许创建表空间）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE TABLESPACE ts_comm_test LOCATION '/path/to/tablespace';