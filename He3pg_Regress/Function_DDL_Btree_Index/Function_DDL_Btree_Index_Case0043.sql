-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例43: 创建B-Tree索引（表达式多列部分唯一降序）。预期结果：成功
--Step1: 创建表达式多列部分唯一降序B-Tree索引
CREATE UNIQUE INDEX idx_btree_expr_multi_partial_unique_desc ON test_btree ((id + 1) DESC, name DESC) WHERE id > 1;



