-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，但没有目标列且 ORDER BY 不在 GROUP BY 中，预期失败
SELECT count(*) FROM test_missing_target GROUP BY a ORDER BY b;
-- 预期错误：
-- ERROR:  column "test_missing_target.b" must appear in the GROUP BY clause or be used in an aggregate function