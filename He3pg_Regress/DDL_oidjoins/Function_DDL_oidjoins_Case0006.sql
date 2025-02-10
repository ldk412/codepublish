-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_class 表中的 relnamespace 是否存在无效的外键引用
SELECT ctid, relnamespace
FROM pg_catalog.pg_class fk
WHERE relnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.relnamespace);
-- 预期结果：(0 rows)

-- 检查 pg_class 表中的 relowner 是否存在无效的外键引用
SELECT ctid, relowner
FROM pg_catalog.pg_class fk
WHERE relowner != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.relowner);
-- 预期结果：(0 rows)