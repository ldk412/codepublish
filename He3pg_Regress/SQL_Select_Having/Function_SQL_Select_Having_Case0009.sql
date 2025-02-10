-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 错误用法：引用了未分组的列，预期失败
SELECT 1 AS one FROM test_having HAVING a > 1;
-- 预期错误：
-- ERROR:  column "test_having.a" must appear in the GROUP BY clause or be used in an aggregate function