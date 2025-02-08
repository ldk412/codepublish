-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例19: 测试布尔值在存储过程中的使用。预期结果：成功
--Step 1: 创建一个存储过程，使用布尔值逻辑
CREATE OR REPLACE PROCEDURE test_procedure(IN b bool) LANGUAGE plpgsql AS $$
BEGIN
    IF b THEN
        RAISE NOTICE 'Boolean is true';
    ELSE
        RAISE NOTICE 'Boolean is false';
    END IF;
END;
$$;

--Step 2: 调用存储过程
CALL test_procedure(true);
CALL test_procedure(false);



