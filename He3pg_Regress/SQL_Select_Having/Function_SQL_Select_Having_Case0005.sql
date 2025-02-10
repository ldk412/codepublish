-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- HAVING 子句与聚合函数结合，成功
SELECT c, max(a) FROM test_having
GROUP BY c HAVING count(*) > 2 OR min(a) = max(a)
ORDER BY c;
-- 预期结果：
--     c     | max 
-- ----------+-----
--  XXXX     |   0
--  bbbb     |   5
-- (2 rows)