-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例6：重建索引并验证fillfactor
-- 用例描述：重建GiST索引，并验证新的fillfactor设置是否生效。
alter index gist_pointidx SET (fillfactor = 40);
reindex index gist_pointidx;
-- 预期结果：索引重建成功，fillfactor设置生效。

