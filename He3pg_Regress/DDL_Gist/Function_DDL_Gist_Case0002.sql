-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例2：验证GiST索引的fillfactor和buffering选项
-- 用例描述：验证GiST索引的fillfactor和buffering选项是否可以正确设置。
create index gist_pointidx2 on gist_point_tbl using gist(p) with (buffering = on, fillfactor=50);
create index gist_pointidx3 on gist_point_tbl using gist(p) with (buffering = off);
create index gist_pointidx4 on gist_point_tbl using gist(p) with (buffering = auto);
drop index gist_pointidx2, gist_pointidx3, gist_pointidx4;
-- 预期结果：索引创建成功，并且可以正确设置fillfactor和buffering选项。
测试用例3：验证GiST索引的非法buffering和fillfactor值

