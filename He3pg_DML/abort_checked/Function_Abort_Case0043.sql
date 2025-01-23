-- @testpoint: 删除数据库后回滚，合理报错
-- @owner: fanfada

--step1：创建数据库;expect：成功
DROP DATABASE IF EXISTS D_ABORT_043;
CREATE DATABASE DB_ABORT_043;
--step2：开始事务;expect：成功
START TRANSACTION;
--step3：查看数据;expect：成功
SELECT DATNAME FROM PG_DATABASE WHERE DATNAME='db_abort_043';
--step4：删除数据库;expect：失败
DROP DATABASE IF EXISTS DB_ABORT_043;
--step5：回滚事务;expect：成功
rollback;
--step6:查看数据;expect：成功
SELECT DATNAME FROM PG_DATABASE WHERE DATNAME='db_abort_043';
--step7：清理环境;expect：成功
DROP DATABASE  DB_ABORT_043;
