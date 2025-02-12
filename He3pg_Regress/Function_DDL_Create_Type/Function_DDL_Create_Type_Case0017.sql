-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例17: 测试自定义类型的存储参数。预期结果：失败
--Step1: 创建自定义类型
CREATE TYPE storage_type AS (value INT);

--Step2: 设置存储参数
ALTER TYPE storage_type SET (storage = plain); --失败




