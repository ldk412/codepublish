-- @testpoint: 删除普通表后回滚，合理报错
-- @owner: fanfada

--step1：创建表     expect：成功
DROP TABLE IF EXISTS T_ABORT_015 CASCADE;
CREATE TABLE T_ABORT_015
(
    ID INT NOT NULL
);
--step2：开始事务；expect：成功
START TRANSACTION;
--step3：删除表；expect：成功
DROP TABLE T_ABORT_015;
--合理报错
SELECT *
FROM T_ABORT_015;
--step4：回滚事务；expect：成功
rollback;
--step5：查看表；expect：成功
SELECT *
FROM T_ABORT_015;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_015 CASCADE;
