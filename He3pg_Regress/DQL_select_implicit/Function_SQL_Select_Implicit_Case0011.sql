-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY，引用列位置超出范围，预期失败
SELECT c, count(*) FROM test_missing_target GROUP BY 3;
-- 预期错误：
-- ERROR:  GROUP BY position 3 is not in select list