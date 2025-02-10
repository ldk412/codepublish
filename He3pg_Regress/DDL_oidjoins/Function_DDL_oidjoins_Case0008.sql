-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_database 表中的 datdba 是否存在无效的外键引用
SELECT ctid, datdba
FROM pg_catalog.pg_database fk
WHERE datdba != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.datdba);
-- 预期结果：(0 rows)

-- 检查 pg_database 表中的 dattablespace 是否存在无效的外键引用
SELECT ctid, dattablespace
FROM pg_catalog.pg_database fk
WHERE dattablespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_tablespace pk WHERE pk.oid = fk.dattablespace);
-- 预期结果：(0 rows)