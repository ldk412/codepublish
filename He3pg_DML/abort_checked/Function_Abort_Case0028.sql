-- @testpoint: 删除视图后回滚，合理报错
-- @owner: fanfada

--step1：创建视图;expect：成功
DROP VIEW IF EXISTS V_ABORT_028 CASCADE;
CREATE VIEW V_ABORT_028 AS
SELECT * FROM pg_tablespace WHERE spcname = 'pg_default';
--step2:开始事务;expect：成功
START TRANSACTION;
--step3：删除视图;expect：成功
DROP VIEW V_ABORT_028;
--step4：查询视图;expect：失败
SELECT * FROM V_ABORT_028 ;
--step5：回滚事务;expect：成功
rollback;
--step6：查询视图;expect：成功
SELECT * FROM V_ABORT_028 ;
--step7：删除视图;expect：成功
DROP VIEW V_ABORT_028;
