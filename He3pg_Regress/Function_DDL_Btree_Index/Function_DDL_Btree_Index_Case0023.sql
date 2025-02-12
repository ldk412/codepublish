-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例23: 验证表达式降序B-Tree索引。预期结果：成功
--Step1: 查询数据
SELECT * FROM test_btree ORDER BY id + 1 DESC;



