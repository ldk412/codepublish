-- @testpoint: 创建增量物化视图后回滚，合理报错
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE IF EXISTS T_ABORT_026 CASCADE;
DROP VIEW IF EXISTS V_ABORT_026 CASCADE;
CREATE TABLE T_ABORT_026(c1 INT, c2 INT);
--step2: 插入数据；expect：成功
INSERT INTO T_ABORT_026 VALUES(1, 1);
INSERT INTO T_ABORT_026 VALUES(2, 2);
--step3:开启事务；expect：成功
START TRANSACTION;
--step4：创建全量物化视图；expect：成功
CREATE  MATERIALIZED VIEW V_ABORT_026 AS SELECT * FROM T_ABORT_026;
SELECT * FROM V_ABORT_026 ;
--step5：回滚事务；expect：成功
rollback;
--step6：查看视图；expect：失败
SELECT * FROM V_ABORT_026 ;
--step7：清理环境；expect：成功
DROP TABLE T_ABORT_026 CASCADE;
DROP MATERIALIZED VIEW if exists V_ABORT_026 CASCADE;
