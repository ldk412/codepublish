-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例23: 测试自定义类型的重命名。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 重命名自定义类型
ALTER TYPE custom_type RENAME TO renamed_type;

--Step3: 验证重命名
SELECT typname FROM pg_type WHERE typname = 'renamed_type';



