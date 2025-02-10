-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例22: 测试聚合函数的默认值和注释。预期结果：成功
--Step 1: 创建一个聚合函数，使用默认值
DROP AGGREGATE IF EXISTS default_sum(int4);
CREATE AGGREGATE default_sum (int4) (
   sfunc = int4pl, stype = int4, initcond = '0'
);

--Step 2: 为聚合函数添加注释
COMMENT ON AGGREGATE default_sum (int4) IS 'default sum aggregate';


