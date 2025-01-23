-- @testpoint: 创建普通表后回滚，合理报错
-- @owner: fanfada

--step1：开始事务；expect：成功
DROP TABLE if exists T_ABORT_007 CASCADE;
START TRANSACTION;

--step2：创建表；expect：成功
CREATE TABLE T_ABORT_007
(
    ID INT NOT NULL
);

--step3：查看表；expect：成功
SELECT *
FROM T_ABORT_007;

--step4：回滚事务；expect：成功
rollback;

--step5：查看表；expect：失败
SELECT *
FROM T_ABORT_007;

--step6：清理环境；expect：成功
DROP TABLE if exists T_ABORT_007 CASCADE;
