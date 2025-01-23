-- @testpoint: 调用函数后回滚
-- @owner: fanfada

--step1：创建函数    expect：成功
CREATE FUNCTION func_add_abort_038(num1 integer, num2 integer) RETURNS integer
    language plpgsql
AS
$$
BEGIN
    RETURN num1 + num2;
END;
$$;
/
--step2：开始事务     expect：成功
START TRANSACTION;
--step3：调用函数     expect：成功
select func_add_abort_038(5, 9);
--step4：回滚事务     expect：成功
rollback;
--step5：调用函数     expect：成功
select func_add_abort_038(5, 9);
--step6：清理环境     expect：成功
DROP FUNCTION func_add_abort_038;
