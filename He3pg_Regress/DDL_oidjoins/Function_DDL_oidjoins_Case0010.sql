-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_language 表中的 lanowner 是否存在无效的外键引用
SELECT ctid, lanowner
FROM pg_catalog.pg_language fk
WHERE lanowner != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.lanowner);
-- 预期结果：(0 rows)

-- 检查 pg_language 表中的 lanplcallfoid 是否存在无效的外键引用
SELECT ctid, lanplcallfoid
FROM pg_catalog.pg_language fk
WHERE lanplcallfoid != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_proc pk WHERE pk.oid = fk.lanplcallfoid);
-- 预期结果：(0 rows)