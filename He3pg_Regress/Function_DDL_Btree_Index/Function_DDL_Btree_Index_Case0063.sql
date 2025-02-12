-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例63: 删除多列部分唯一降序B-Tree索引（包含NULL值，降序，表达式，部分条件，降序，表达式）。预期结果：成功
--Step1: 删除多列部分唯一降序索引
DROP INDEX idx_btree_expr_multi_partial_unique_desc_null_desc_partial_desc_expr;



