-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例26: 验证部分降序B-Tree索引。预期结果：成功
--Step1: 查询数据
SELECT * FROM test_btree WHERE id > 1 ORDER BY id DESC;



