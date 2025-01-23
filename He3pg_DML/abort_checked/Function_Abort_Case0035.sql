-- @testpoint: 调用存储过程后回滚
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE IF EXISTS T_ABORT_035 CASCADE;
DROP  PROCEDURE IF EXISTS  proc35 ;
CREATE TABLE T_ABORT_035(a integer);
--step2：创建存储过程；expect：成功
CREATE PROCEDURE proc35() SECURITY INVOKER language plpgsql AS $$
BEGIN
 INSERT INTO T_ABORT_035 VALUES(1234);
END;
$$;
/
--step3：开始事务；expect：成功
START TRANSACTION;
--step4:调用存储过程；expect：成功
call proc35();
SELECT * FROM  T_ABORT_035;
--step4：回滚事务；expect：成功
rollback;
--step5：查询表；expect：成功
SELECT * FROM  T_ABORT_035;
--step6：清理环境；expect：成功
DROP  PROCEDURE IF EXISTS  proc35;
DROP TABLE T_ABORT_035 CASCADE;
