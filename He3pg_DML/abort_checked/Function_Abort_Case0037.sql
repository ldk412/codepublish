-- @testpoint: 删除函数后回滚,合理报错
-- @owner: fanfada

--step1：创建函数；expect：成功
CREATE FUNCTION func_add_abort_037(num1 integer, num2 integer) RETURNS integer
    language plpgsql
AS
$$
BEGIN
    RETURN num1 + num2;
END;

$$;
/
--step2：调用函数；expect：成功
select func_add_abort_037(6,9);
--step3：开始事务；expect：成功
START TRANSACTION;
--step4：删除函数；expect：成功
DROP FUNCTION func_add_abort_037;
--step5：调用函数；expect：失败
select func_add_abort_037(6, 9);
--step6：回滚事务；expect：成功
rollback;
--step7：调用函数；expect：成功
select func_add_abort_037(6, 9);
--step8：清理环境；expect：成功
DROP FUNCTION func_add_abort_037;
