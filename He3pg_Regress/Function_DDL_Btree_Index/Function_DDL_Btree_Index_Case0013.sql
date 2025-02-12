-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例13: 创建B-Tree索引（部分）。预期结果：成功
--Step1: 创建部分B-Tree索引
CREATE INDEX idx_btree_partial ON test_btree (id) WHERE id > 1;



