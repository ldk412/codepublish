-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 11：测试时间戳的 OVERLAPS 运算
-- 用例描述：测试时间戳的 OVERLAPS 运算。
-- Step1：测试时间戳的 OVERLAPS 运算
SELECT (timestamp with time zone '2000-11-27', timestamp with time zone '2000-11-28')
  OVERLAPS (timestamp with time zone '2000-11-27 12:00', timestamp with time zone '2000-11-30') AS "True";
SELECT (timestamp with time zone '2000-11-26', timestamp with time zone '2000-11-27')
  OVERLAPS (timestamp with time zone '2000-11-27 12:00', timestamp with time zone '2000-11-30') AS "False";
-- 预期结果：第一条查询返回 True，第二条查询返回 False
测试用例 12：测试时间的 OVERLAPS 运算

