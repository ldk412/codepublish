-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例37: 创建B-Tree索引（部分唯一降序）。预期结果：成功
--Step1: 创建部分唯一降序B-Tree索引
CREATE UNIQUE INDEX idx_btree_partial_unique_desc ON test_btree (id DESC) WHERE id > 1;



