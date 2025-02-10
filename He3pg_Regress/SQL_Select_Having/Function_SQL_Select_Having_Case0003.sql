-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- HAVING 子句等效于 WHERE 子句的情况，成功
SELECT b, c FROM test_having
GROUP BY b, c HAVING b = 3 ORDER BY b, c;
-- 预期结果：
--  b |    c     
-- ---+----------
--  3 | BBBB    
--  3 | bbbb    
-- (2 rows)