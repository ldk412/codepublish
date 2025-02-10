-- @testpoint: Regress, Function, DQL_Select_Distinct_On
-- @owner: zhangrongzhen 
-- 测试用例3：使用 DISTINCT ON 查询，失败
-- 预期失败：SELECT DISTINCT ON 的表达式必须与 ORDER BY 的初始表达式匹配
SELECT DISTINCT ON (string4, ten) string4, two, ten
   FROM onek
   ORDER BY string4 using <, two using <, ten using <;
-- 预期结果：
-- ERROR:  SELECT DISTINCT ON expressions must match initial ORDER BY expressions

