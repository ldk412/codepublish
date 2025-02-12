-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例20: 验证多列降序B-Tree索引。预期结果：成功
--Step1: 查询数据
SELECT * FROM test_btree ORDER BY id DESC, name DESC;



