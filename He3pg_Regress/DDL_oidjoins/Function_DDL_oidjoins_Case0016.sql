-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_ts_dict 表中的 dictnamespace 是否存在无效的外键引用
SELECT ctid, dictnamespace
FROM pg_catalog.pg_ts_dict fk
WHERE dictnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.dictnamespace);
-- 预期结果：(0 rows)

-- 检查 pg_ts_dict 表中的 dictowner 是否存在无效的外键引用
SELECT ctid, dictowner
FROM pg_catalog.pg_ts_dict fk
WHERE dictowner != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.dictowner);
-- 预期结果：(0 rows)