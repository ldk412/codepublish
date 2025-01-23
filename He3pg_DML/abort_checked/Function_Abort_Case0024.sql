-- @testpoint: 创建视图后回滚,合理报错
-- @owner: fanfada

--step1：开始事务     expect：成功
DROP VIEW IF EXISTS V_ABORT_024 CASCADE;
START TRANSACTION;
--step2：创建视图     expect：成功
CREATE VIEW V_ABORT_024 AS
SELECT * FROM pg_tablespace WHERE spcname = 'pg_default';
--step3：查看视图       expect：成功
SELECT * FROM V_ABORT_024 ;
--step4：回滚事务   expect：成功
rollback;
--step5：查看视图    expect：失败
SELECT * FROM V_ABORT_024 ;
--step6：清理环境；expect：成功
DROP VIEW IF EXISTS V_ABORT_024;
