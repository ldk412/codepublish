-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例78：测试回溯引用与非贪婪量词的组合，成功
SELECT regexp_matches('Programmer', '(\w)(.*?\1)', 'g');
-- 预期结果：{r,ogr} {m,m}

