-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建Hash索引
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE hash_i4_heap (
                              seqno 		int4,
                              random 		int4
);



-- 创建Hash索引，成功
CREATE INDEX hash_i4_index ON hash_i4_heap USING hash (random int4_ops);

--清理环境
drop table hash_i4_heap;