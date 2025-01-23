-- @testpoint: 创建函数后回滚，合理报错
-- @owner: fanfada

--step1：开始事务;expect：成功
START TRANSACTION;
--step2：创建函数;expect：成功
CREATE FUNCTION func_add_abort_036(num1 integer, num2 integer) RETURNS integer
    language plpgsql
AS
$$
BEGIN
    RETURN num1 + num2;
END;
$$;
/
--step3：调用函数;expect：成功
CALL func_add_abort_036(5,6);
--step4：回滚事务;expect：成功
rollback;
--step5：调用函数;expect：失败
select func_add_abort_036(5, 6);
--step6：清理环境;expect：成功
DROP FUNCTION IF EXISTS func_add_abort_036;
