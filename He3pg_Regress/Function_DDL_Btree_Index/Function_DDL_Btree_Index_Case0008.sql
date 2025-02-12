-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例8: 验证多列B-Tree索引。预期结果：成功
--Step1: 查询数据
SELECT * FROM test_btree WHERE id = 2 AND name = 'Bob';



