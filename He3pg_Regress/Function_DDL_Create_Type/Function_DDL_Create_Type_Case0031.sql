-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例31: 测试自定义类型的存储过程。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建存储过程
CREATE PROCEDURE custom_procedure(INOUT col custom_type) AS $$
BEGIN
    col := (col).value + 1;
END;
$$ LANGUAGE plpgsql;
/
--Step3: 调用存储过程
CALL custom_procedure((1));

--Step4: 查询结果
SELECT * FROM custom_table;

