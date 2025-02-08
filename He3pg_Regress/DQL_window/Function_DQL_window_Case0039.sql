-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例38：窗口函数在GROUP BY表达式中，成功

-- SQL语句
explain (costs off)
select first_value(max(x)) over (), y
  from (select unique1 as x, ten+four as y from tenk1) ss
  group by y;

-- 预期结果：执行成功