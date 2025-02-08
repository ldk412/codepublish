-- @testpoint: Regress, Function, Create_Misc
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE tenk1 (
                       unique1		int4,
                       unique2		int4,
                       two			int4,
                       four		int4,
                       ten			int4,
                       twenty		int4,
                       hundred		int4,
                       thousand	int4,
                       twothousand	int4,
                       fivethous	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
) ;
CREATE TABLE tenk2 (
                       unique1 	int4,
                       unique2 	int4,
                       two 	 	int4,
                       four 		int4,
                       ten			int4,
                       twenty 		int4,
                       hundred 	int4,
                       thousand 	int4,
                       twothousand int4,
                       fivethous 	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
);






-- 插入数据到tenk2表，成功
INSERT INTO tenk2 SELECT * FROM tenk1;


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


