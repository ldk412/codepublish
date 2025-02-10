-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_ts_template 表中的 tmplnamespace 是否存在无效的外键引用
SELECT ctid, tmplnamespace
FROM pg_catalog.pg_ts_template fk
WHERE tmplnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.tmplnamespace);
-- 预期结果：(0 rows)