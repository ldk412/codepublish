-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建其他测试表
CREATE TABLE aggtest (
	a 			int2,
	b			float4
);
CREATE TABLE hash_i4_heap (
	seqno 		int4,
	random 		int4
);
CREATE TABLE hash_name_heap (
	seqno 		int4,
	random 		name
);
CREATE TABLE hash_txt_heap (
	seqno 		int4,
	random 		text
);
CREATE TABLE hash_f8_heap (
	seqno		int4,
	random 		float8
);

DROP TABLE IF EXISTS aggtest;
DROP TABLE IF EXISTS hash_i4_heap;
DROP TABLE IF EXISTS hash_name_heap;
DROP TABLE IF EXISTS hash_txt_heap;
DROP TABLE IF EXISTS hash_f8_heap;