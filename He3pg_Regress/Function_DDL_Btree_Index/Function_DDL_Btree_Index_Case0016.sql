-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例16: 创建B-Tree索引（降序）。预期结果：成功
--Step1: 创建降序B-Tree索引
CREATE INDEX idx_btree_desc ON test_btree (id DESC);



