-- @testpoint: 修改函数后回滚,合理报错
-- @owner: fanfada

--step1：创建函数；expect：成功
CREATE FUNCTION func_add_abort_039(num1 integer, num2 integer) RETURNS INTEGER
    language plpgsql
AS
$$
BEGIN
    RETURN num1 + num2;
END;
$$;
/
--step2：调用函数;expect：成功
CALL func_add_abort_039(5,6);
--step3：开始事务;expect：成功
START TRANSACTION;
--step4：修改函数;expect：成功
    ALTER FUNCTION func_add_abort_039(INTEGER, INTEGER) RENAME TO add_two_number;
--step5：调用函数;expect：失败
select func_add_abort_039(5, 6);
--step6：回滚事务;expect：成功
rollback;
--step7：调用函数;expect：成功
select func_add_abort_039(5, 6);
--step8：清理清理;expect：成功
DROP FUNCTION func_add_abort_039;
