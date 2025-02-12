-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 重命名非表关系
-- 重命名不存在的索引，预期失败
-- ALTER INDEX IF EXISTS __onek_unique1 RENAME TO attmp_onek_unique1;
-- ALTER INDEX IF EXISTS __attmp_onek_unique1 RENAME TO onek_unique1;
-- 创建表
DROP TABLE IF EXISTS onek;
CREATE TABLE onek (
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
);



-- 创建B-tree索引，成功
CREATE INDEX onek_unique1 ON onek USING btree(unique1 int4_ops);

ALTER INDEX onek_unique1 RENAME TO attmp_onek_unique1;
ALTER INDEX attmp_onek_unique1 RENAME TO onek_unique1;
SET ROLE regress_alter_table_user1;
RESET ROLE;