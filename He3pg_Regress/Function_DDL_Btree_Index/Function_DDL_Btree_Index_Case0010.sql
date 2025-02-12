-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例10: 创建B-Tree索引（表达式）。预期结果：成功
--Step1: 创建表达式B-Tree索引
CREATE INDEX idx_btree_expr ON test_btree ((id + 1));



