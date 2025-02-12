-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例35: 验证表达式唯一降序B-Tree索引。预期结果：失败
--Step1: 插入重复数据（应失败）
INSERT INTO test_btree VALUES (1, 'Alice'); -- 应失败



