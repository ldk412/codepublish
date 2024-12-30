
-- @testpoint: 创建ustore表后回滚，合理报错

--step1：开始事务；expect：成功
DROP TABLE if exists T_ABORT_013 CASCADE;
START TRANSACTION;
--step2：创建ustore表；expect：成功
CREATE  TABLE T_ABORT_013
(
    id int ,
    name varchar(10)
)with (storage_type = ustore);
--step3：插入数据；expect：成功
insert into T_ABORT_013 values(01,'0001');
--step4：查看分区表；expect：成功
SELECT * FROM  T_ABORT_013;
--step5：回滚； expect：成功
ABORT;
--step6：查看分区表；expect：失败
SELECT * FROM  T_ABORT_013;
--step7：清理环境；expect：成功
DROP TABLE if exists T_ABORT_013 CASCADE;


