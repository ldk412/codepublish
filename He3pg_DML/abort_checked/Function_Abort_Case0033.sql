-- @testpoint: 创建存储过程后回滚,合理报错
-- @owner: fanfada

--step1：创建表;expect：成功
DROP TABLE IF EXISTS T_ABORT_033 CASCADE;
CREATE TABLE T_ABORT_033
(
    a integer
);
--step2：开始事务;expect：成功
START TRANSACTION;
--step3：创建存储过程;expect：成功
CREATE PROCEDURE proc33() LANGUAGE plpgsql
    SECURITY INVOKER AS
$$
BEGIN
    SELECT * FROM T_ABORT_033;
END;

$$;
-- /
--step4：回滚事务;expect：成功
rollback;
--step5：调用存储过程;expect：合理报错
call proc33();
--step6：清理环境；expect：成功
DROP PROCEDURE IF EXISTS proc33;
DROP TABLE T_ABORT_033 CASCADE;
