-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例4：插入数据并验证索引
-- 用例描述：向表中插入大量数据，验证GiST索引是否正常工作。
insert into gist_point_tbl (id, p)
select g, point(g*10, g*10) from generate_series(1, 10000) g;
insert into gist_point_tbl (id, p)
select g+100000, point(g*10+1, g*10+1) from generate_series(1, 10000) g;
-- 预期结果：数据插入成功，索引能够正确处理插入的数据。
测试用例5：删除数据并验证VACUUM操作

