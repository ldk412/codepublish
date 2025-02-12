-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例7: 创建B-Tree索引（多列）。预期结果：成功
--Step1: 创建多列B-Tree索引
CREATE INDEX idx_btree_multi ON test_btree (id, name);



