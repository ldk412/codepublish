-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例4: 创建B-Tree索引（唯一）。预期结果：成功
--Step1: 创建唯一B-Tree索引
CREATE UNIQUE INDEX idx_btree_unique ON test_btree (id);


