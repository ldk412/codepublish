-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例44: 验证表达式多列部分唯一降序B-Tree索引。预期结果：失败
--Step1: 插入重复数据（应失败）
INSERT INTO test_btree VALUES (2, 'Bob'); -- 应失败



