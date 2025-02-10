-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 使用 HAVING 子句过滤分组结果，成功
SELECT b, c FROM test_having
GROUP BY b, c HAVING count(*) = 1 ORDER BY b, c;
-- 预期结果：
--  b |    c     
-- ---+----------
--  1 | XXXX    
--  3 | bbbb    
-- (2 rows)