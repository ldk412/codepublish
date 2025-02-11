-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例21: 测试自定义类型的权限。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 更改类型的所有者
ALTER TYPE custom_type OWNER TO postgres;

--Step3: 验证权限
SELECT typowner FROM pg_type WHERE typname = 'custom_type';



