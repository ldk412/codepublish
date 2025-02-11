-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例3：验证GiST索引的非法buffering和fillfactor值
-- 用例描述：验证GiST索引的非法buffering和fillfactor值是否会被拒绝。
create index gist_pointidx5 on gist_point_tbl using gist(p) with (buffering = invalid_value);
create index gist_pointidx5 on gist_point_tbl using gist(p) with (fillfactor=9);
create index gist_pointidx5 on gist_point_tbl using gist(p) with (fillfactor=101);
-- 预期结果：索引创建失败，因为buffering和fillfactor的值无效。
测试用例4：插入数据并验证索引

