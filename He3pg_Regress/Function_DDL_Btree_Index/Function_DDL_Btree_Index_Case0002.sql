-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例2: 验证B-Tree索引。预期结果：成功
--Step1: 插入数据
INSERT INTO test_btree VALUES (1, 'Alice'), (2, 'Bob'), (3, 'Charlie');

--Step2: 查询数据
SELECT * FROM test_btree WHERE id = 2;

