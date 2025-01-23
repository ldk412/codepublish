-- @testpoint: 删除存储过程后回滚，合理报错
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE IF EXISTS T_ABORT_034 CASCADE;
DROP  PROCEDURE IF EXISTS  proc34 ;
CREATE TABLE T_ABORT_034(a integer);
--step2：创建存储过程；expect：成功
CREATE PROCEDURE proc34() language plpgsql AS $$
BEGIN
 INSERT INTO T_ABORT_034 VALUES(1234);
END;
$$;
/
--step3：开始事务；expect：成功
START TRANSACTION;
--step4:删除存储过程；expect：删除成功，调用失败
DROP PROCEDURE proc34;
call proc34();
--step5：回滚事务；expect：成功
rollback;
--step6：调用存储过程；expect：成功
call proc34();
--step7：清理环境；expect：成功
DROP  PROCEDURE IF EXISTS  proc34;
DROP TABLE T_ABORT_034 CASCADE;
