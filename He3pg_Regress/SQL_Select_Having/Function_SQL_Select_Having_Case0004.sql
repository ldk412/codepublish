-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 复杂的 HAVING 条件，成功
SELECT lower(c), count(c) FROM test_having
GROUP BY lower(c) HAVING count(*) > 2 OR min(a) = max(a)
ORDER BY lower(c);
-- 预期结果：
--  lower | count 
-- -------+-------
--  bbbb  |     3
--  cccc  |     4
--  xxxx  |     1
-- (3 rows)