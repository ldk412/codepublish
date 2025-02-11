-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例5：删除数据并验证VACUUM操作
-- 用例描述：从表中删除部分数据，验证VACUUM操作是否能够正确清理索引。
delete from gist_point_tbl where id % 2 = 1;
delete from gist_point_tbl where id < 10000;
vacuum analyze gist_point_tbl;
-- 预期结果：数据删除成功，VACUUM操作能够正确清理索引。
测试用例6：重建索引并验证fillfactor

