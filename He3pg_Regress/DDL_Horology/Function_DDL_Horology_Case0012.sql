-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 12：测试时间的 OVERLAPS 运算
-- 用例描述：测试时间的 OVERLAPS 运算。
-- Step1：测试时间的 OVERLAPS 运算
SELECT (time '00:00', time '01:00')
  OVERLAPS (time '00:30', time '01:30') AS "True";
SELECT (time '00:00', interval '1 hour')
  OVERLAPS (time '00:30', interval '1 hour') AS "True";
SELECT (time '00:00', interval '1 hour')
  OVERLAPS (time '01:30', interval '1 hour') AS "False";
-- 预期结果：前两条查询返回 True，第三条查询返回 False
测试用例 13：测试时间戳的格式化

