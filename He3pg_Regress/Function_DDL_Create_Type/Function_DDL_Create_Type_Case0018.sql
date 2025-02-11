-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例18: 测试自定义类型的分类和优先级。预期结果：失败
--Step1: 创建自定义类型
DROP TYPE IF EXISTS category_type CASCADE;
CREATE TYPE category_type AS (value INT);

--Step2: 设置分类和优先级
ALTER TYPE category_type SET (category = 'U', preferred = true); --失败





