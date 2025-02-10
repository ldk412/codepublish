-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例33：测试部分索引的查询，成功
SELECT unique2 FROM onek2 WHERE unique2 = 11 AND stringu1 < 'B';
-- 预期结果：返回匹配的行

