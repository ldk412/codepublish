-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例35：测试部分索引的查询，成功
SELECT unique1, unique2 FROM onek2
  WHERE (unique2 = 11 OR unique1 = 0) AND stringu1 < 'B';
-- 预期结果：返回匹配的行

