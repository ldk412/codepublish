-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 5：Multiple uses are evaluated only once（预期成功）

-- Multiple uses are evaluated only once，预期成功
SELECT count(*) FROM (
  WITH q1(x) AS (SELECT random() FROM generate_series(1, 5))
    SELECT * FROM q1
  UNION
    SELECT * FROM q1
) ss;