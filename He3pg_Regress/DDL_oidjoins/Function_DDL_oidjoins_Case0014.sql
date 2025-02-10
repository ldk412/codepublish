-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_type 表中的 typnamespace 是否存在无效的外键引用
SELECT ctid, typnamespace
FROM pg_catalog.pg_type fk
WHERE typnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.typnamespace);
-- 预期结果：(0 rows)

-- 检查 pg_type 表中的 typowner 是否存在无效的外键引用
SELECT ctid, typowner
FROM pg_catalog.pg_type fk
WHERE typowner != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_authid pk WHERE pk.oid = fk.typowner);
-- 预期结果：(0 rows)