-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 20：use same CTE twice at different subquery levels（预期成功）

-- use same CTE twice at different subquery levels，预期成功
WITH q1(x,y) AS (
    SELECT hundred, sum(ten) FROM tenk1 GROUP BY hundred
  )
SELECT count(*) FROM q1 WHERE y > (SELECT sum(y)/100 FROM q1 qsub);