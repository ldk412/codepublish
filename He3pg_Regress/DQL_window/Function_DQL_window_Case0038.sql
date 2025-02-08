-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例37：窗口函数在ORDER BY表达式中，成功

-- SQL语句
select ten,
  sum(unique1) + sum(unique2) as res,
  rank() over (order by sum(unique1) + sum(unique2)) as rank
from tenk1
group by ten order by ten;

-- 预期结果：执行成功