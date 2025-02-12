-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例34: 创建B-Tree索引（表达式唯一降序）。预期结果：成功
--Step1: 创建表达式唯一降序B-Tree索引
CREATE UNIQUE INDEX idx_btree_expr_unique_desc ON test_btree ((id + 1) DESC);



