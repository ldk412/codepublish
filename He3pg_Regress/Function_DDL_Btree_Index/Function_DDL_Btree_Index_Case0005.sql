-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例5: 验证唯一B-Tree索引。预期结果：成功
--Step1: 插入重复数据（应失败）
INSERT INTO test_btree VALUES (1, 'Alice'); -- 应失败

