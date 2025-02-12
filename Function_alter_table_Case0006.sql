-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 重命名表和临时表
DROP TABLE IF EXISTS attmp;
CREATE TABLE attmp (regtable int);
CREATE TEMP TABLE attmp (attmptable int);
ALTER TABLE attmp RENAME TO attmp_new;
SELECT * FROM attmp; -- 预期失败，表已重命名
SELECT * FROM attmp_new;
ALTER TABLE attmp RENAME TO attmp_new2; -- 预期失败，表已重命名
SELECT * FROM attmp_new2;