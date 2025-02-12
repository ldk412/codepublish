-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例1: 创建B-Tree索引。预期结果：成功
--Step1: 创建表
drop table if exists test_btree cascade ;
CREATE TABLE test_btree (id INT, name TEXT);

--Step2: 创建B-Tree索引
CREATE INDEX idx_btree ON test_btree (id);

