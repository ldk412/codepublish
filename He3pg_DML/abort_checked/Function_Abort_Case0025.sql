-- @testpoint: 创建全量物化视图后回滚,合理报错
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE if exists T_ABORT_025 CASCADE;
DROP MATERIALIZED VIEW if exists V_ABORT_025 CASCADE;
CREATE TABLE T_ABORT_025(c1 int, c2 int);
--step2: 插入数据；expect：成功
INSERT INTO T_ABORT_025 VALUES(1, 1);
INSERT INTO T_ABORT_025 VALUES(2, 2);
--step3:开启事务；expect：成功
START TRANSACTION;
--step4：创建全量物化视图；expect：成功
CREATE MATERIALIZED VIEW V_ABORT_025 AS select c1 from T_ABORT_025;
SELECT * FROM V_ABORT_025 ;
--step5：回滚事务   expect：成功
rollback;
--step6：查看视图    expect：失败
SELECT * FROM V_ABORT_025 ;
--step7：清理环境；expect：成功
DROP TABLE T_ABORT_025 CASCADE;
DROP MATERIALIZED VIEW if exists V_ABORT_025 CASCADE;
