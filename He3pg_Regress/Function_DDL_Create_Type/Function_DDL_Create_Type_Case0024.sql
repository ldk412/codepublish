-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例24: 测试自定义类型的注释。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 添加注释
COMMENT ON TYPE custom_type IS 'This is a custom type';

--Step3: 验证注释
SELECT obj_description(oid, 'pg_type') FROM pg_type WHERE typname = 'custom_type';



