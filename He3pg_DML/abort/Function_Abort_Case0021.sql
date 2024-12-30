
-- @testpoint: 删除ustore表后回滚

--step1：创建ustore表     expect：成功
DROP TABLE if exists T_ABORT_021 CASCADE;
CREATE  TABLE T_ABORT_021
(
    id int ,
    name varchar(10)
)with (storage_type = ustore);
--step2：开始事务；expect：成功
START TRANSACTION;
--step3：删除表；expect：成功
DROP TABLE T_ABORT_021;
SELECT  RELNAME FROM PG_CLASS WHERE RELNAME IN('t_abort_021');
--step4：回滚事务；expect：成功
ABORT;
--step5：查看表；expect：成功
SELECT * FROM  T_ABORT_021;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_021 CASCADE;
