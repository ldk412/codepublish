-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY，列名模糊，但有别名，成功
SELECT x.b, count(*) FROM test_missing_target x, test_missing_target y
WHERE x.a = y.a
GROUP BY x.b ORDER BY x.b;
-- 预期结果：
--  b | count 
-- ---+-------
--  1 |     1
--  2 |     2
--  3 |     3
--  4 |     4

-- 清理环境
DROP TABLE IF EXISTS test_missing_target;