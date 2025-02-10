-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，列名模糊，预期失败
SELECT count(*) FROM test_missing_target x, test_missing_target y
WHERE x.a = y.a
GROUP BY b ORDER BY b;
-- 预期错误：
-- ERROR:  column reference "b" is ambiguous