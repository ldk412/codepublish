-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_ts_config 表中的 cfgnamespace 是否存在无效的外键引用
SELECT ctid, cfgnamespace
FROM pg_catalog.pg_ts_config fk
WHERE cfgnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.cfgnamespace);
-- 预期结果：(0 rows)

-- 检查 pg_ts_config 表中的 cfgowner 是否存在无效的外键引用
SELECT ctid, cfgowner
FROM pg_catalog.pg_ts_config fk
WHERE cfgowner != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.cfgowner);
-- 预期结果：(0 rows)