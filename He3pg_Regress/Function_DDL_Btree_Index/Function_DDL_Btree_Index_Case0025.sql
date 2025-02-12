-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例25: 创建B-Tree索引（部分降序）。预期结果：成功
--Step1: 创建部分降序B-Tree索引
CREATE INDEX idx_btree_partial_desc ON test_btree (id DESC) WHERE id > 1;



