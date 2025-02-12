-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例22: 创建B-Tree索引（表达式降序）。预期结果：成功
--Step1: 创建表达式降序B-Tree索引
CREATE INDEX idx_btree_expr_desc ON test_btree ((id + 1) DESC);



