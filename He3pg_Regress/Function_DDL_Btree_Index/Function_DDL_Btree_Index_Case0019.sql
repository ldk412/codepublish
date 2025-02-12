-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例19: 创建B-Tree索引（多列降序）。预期结果：成功
--Step1: 创建多列降序B-Tree索引
CREATE INDEX idx_btree_multi_desc ON test_btree (id DESC, name DESC);



