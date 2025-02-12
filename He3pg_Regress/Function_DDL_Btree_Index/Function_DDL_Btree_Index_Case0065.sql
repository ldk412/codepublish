-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例65: 验证多列部分唯一降序B-Tree索引（包含NULL值，降序，表达式，部分条件，降序，表达式，部分条件）。预期结果：部分成功
--Step1: 插入包含NULL值的数据
INSERT INTO test_btree VALUES (2, NULL); -- 应成功
INSERT INTO test_btree VALUES (2, 'Bob'); -- 应失败


