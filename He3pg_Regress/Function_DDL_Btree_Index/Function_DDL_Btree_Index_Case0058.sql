-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例58: 创建B-Tree索引（多列部分唯一降序，包含NULL值，降序，表达式，部分条件，降序）。预期结果：成功
--Step1: 创建多列部分唯一降序B-Tree索引，允许NULL值，降序，表达式，部分条件，降序
CREATE UNIQUE INDEX idx_btree_expr_multi_partial_unique_desc_null_desc_partial_desc ON test_btree ((id + 1) DESC, name DESC) WHERE id > 1 AND name IS NOT NULL AND id < 10;



