-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例34: 测试聚合函数的默认值和最终函数修改选项（不可共享）。预期结果：成功
--Step 1: 创建一个聚合函数，使用默认值和最终函数修改选项
DROP AGGREGATE IF EXISTS default_sum(int4);

CREATE AGGREGATE default_sum (int4) (
   sfunc = int4pl, stype = int4, initcond = '0', finalfunc_modify = read_write
);



