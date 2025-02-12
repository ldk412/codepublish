-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 重命名视图,成功
-- 创建表
DROP TABLE IF EXISTS tenk1 cascade;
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
DROP VIEW IF EXISTS attmp_view;
CREATE VIEW attmp_view (unique1) AS SELECT unique1 FROM tenk1;
ALTER TABLE attmp_view RENAME TO attmp_view_new;
SET ROLE regress_alter_table_user1;
RESET ROLE;
DROP VIEW attmp_view_new;