-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例16：清理测试环境
-- 用例描述：清理测试环境，删除测试表和索引。
drop index gist_tbl_point_index;
drop index gist_tbl_box_index;
drop index gist_tbl_multi_index;
drop table gist_tbl;
-- 预期结果：测试环境清理成功。