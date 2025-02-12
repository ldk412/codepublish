-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例28: 创建B-Tree索引（唯一降序）。预期结果：成功
--Step1: 创建唯一降序B-Tree索引
CREATE UNIQUE INDEX idx_btree_unique_desc ON test_btree (id DESC);



