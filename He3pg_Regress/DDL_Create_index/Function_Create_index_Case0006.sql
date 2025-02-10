-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建GIN索引
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE array_index_op_test (
                                     seqno		int4,
                                     i			int4[],
                                     t			text[]
);


-- 创建GIN索引，成功
CREATE INDEX intarrayidx ON array_index_op_test USING gin (i);


--清理环境
drop table array_index_op_test;