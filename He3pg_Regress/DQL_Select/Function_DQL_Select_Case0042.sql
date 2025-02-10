-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例42：测试排序和过滤，成功
SELECT * FROM (VALUES (2), (NULL), (1)) v(k) WHERE k = k ORDER BY k;
-- 预期结果：返回排序后的结果

