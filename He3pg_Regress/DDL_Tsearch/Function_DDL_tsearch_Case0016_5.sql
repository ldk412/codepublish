-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi

-- 测试用例 16.5：测试 to_tsquery 函数的短语查询与距离查询，预期成功
SELECT to_tsquery('english', '(1 <-> 2) <3> a');
SELECT to_tsquery('english', '(1 <3> a) <-> 2');
SELECT to_tsquery('english', '(a <3> 1) <-> 2');
SELECT to_tsquery('english', 'a <3> (1 <-> 2)');
SELECT to_tsquery('english', '1 <3> (a <-> 2)');
SELECT to_tsquery('english', '1 <3> (2 <-> a)');