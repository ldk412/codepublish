-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例79：测试非贪婪迭代的正确匹配（bug #11478），成功
SELECT regexp_matches('foo/bar/baz', '^([^/]+?)(?:/([^/]+?))(?:/([^/]+?))?$', '');
-- 预期结果：{foo,bar,baz}

